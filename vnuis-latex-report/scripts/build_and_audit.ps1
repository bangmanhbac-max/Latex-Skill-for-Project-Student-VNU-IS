param(
  [Parameter(Mandatory = $true)]
  [string]$ReportDir,
  [string]$OutputZip = ""
)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $ReportDir)) {
  throw "Report directory not found: $ReportDir"
}

Push-Location $ReportDir
try {
  # 1. Audit strict formatting rules across active .tex files
  $texFiles = @()
  foreach ($f in @("cover.tex", "frontmatter.tex", "references.tex")) {
    if (Test-Path $f) { $texFiles += (Resolve-Path $f).Path }
  }
  if (Test-Path "chapters") {
    $texFiles += (Get-ChildItem "chapters\*.tex" | Sort-Object Name | ForEach-Object { $_.FullName })
  }

  $rawAll = ($texFiles | ForEach-Object { Get-Content $_ -Raw }) -join "`n"
  # Strip tables, code blocks, and TikZ diagrams before checking prose ampersands
  $noBlocks = [regex]::Replace(
    $rawAll,
    '\\begin\{(?:tabular|tabularx|longtable|array|bmatrix|cases|lstlisting|codebox|verbatim|tikzpicture)\}[\s\S]*?\\end\{(?:tabular|tabularx|longtable|array|bmatrix|cases|lstlisting|codebox|verbatim|tikzpicture)\}',
    ''
  )
  # Also ignore comment lines
  $noComments = (($noBlocks -split "`r?`n") | Where-Object { $_ -notmatch '^\s*%' }) -join "`n"
  $ampProse = ([regex]::Matches($noComments, '(\\&|(?<![\\])&)')).Count

  $chapterFiles = if (Test-Path "chapters") { Get-ChildItem "chapters\*.tex" | ForEach-Object { $_.FullName } } else { @() }
  $rawChapters = if ($chapterFiles.Count -gt 0) { ($chapterFiles | ForEach-Object { Get-Content $_ -Raw }) -join "`n" } else { "" }
  $noChapCode = [regex]::Replace($rawChapters, '\\begin\{(?:codebox|lstlisting|verbatim|tikzpicture)\}[\s\S]*?\\end\{(?:codebox|lstlisting|verbatim|tikzpicture)\}', '')
  $fmtHits = ([regex]::Matches($noChapCode, '\\(?:textbf|textit|emph)\{')).Count
  $multiCites = ([regex]::Matches($rawChapters, '\\cite\{[^}]*,[^}]*\}')).Count
  $phLeft = ([regex]::Matches($rawChapters, '\\screenshotplaceholder\{')).Count

  Write-Output "AMP_PROSE:$ampProse FORMAT_HITS:$fmtHits MULTI_CITES:$multiCites PLACEHOLDERS_LEFT:$phLeft"

  # 2. Dual-engine compilation (pdfLaTeX 3 passes + XeLaTeX 2 passes)
  Remove-Item -ErrorAction SilentlyContinue main.aux, main.out, main.toc, main.lof, main.lot
  pdflatex -interaction=nonstopmode main.tex | Out-Null; $p1 = $LASTEXITCODE
  pdflatex -interaction=nonstopmode main.tex | Out-Null; $p2 = $LASTEXITCODE
  pdflatex -interaction=nonstopmode main.tex | Out-Null; $p3 = $LASTEXITCODE
  Write-Output "PDFLATEX_EXITS: $p1 $p2 $p3"

  Remove-Item -ErrorAction SilentlyContinue main.aux, main.out, main.toc, main.lof, main.lot
  xelatex -interaction=nonstopmode main.tex | Out-Null; $x1 = $LASTEXITCODE
  xelatex -interaction=nonstopmode main.tex | Out-Null; $x2 = $LASTEXITCODE
  Write-Output "XELATEX_EXITS: $x1 $x2"

  $log = Get-Content main.log -Raw
  $undef = ([regex]::Matches($log, "There were undefined references|Reference `.*?' on page .* undefined|LaTeX Warning: There were multiply-defined labels")).Count
  $errs = ([regex]::Matches($log, '^! ', 'Multiline')).Count
  $pages = ([regex]::Match($log, 'Output written on main\.pdf \((\d+) pages')).Groups[1].Value
  Write-Output "ERRORS:$errs UNDEF:$undef PAGES:$pages"

  # 3. Package clean Overleaf ZIP with forward slashes
  if ($OutputZip -ne "") {
    if (Test-Path $OutputZip) { Remove-Item $OutputZip -Force }
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [System.IO.Compression.ZipFile]::Open($OutputZip, 'Create')

    $packFiles = New-Object System.Collections.Generic.List[string]
    $packFiles.Add((Resolve-Path "main.tex").Path)
    foreach ($f in $texFiles) { $packFiles.Add($f) }

    $combinedTex = ($packFiles | ForEach-Object { Get-Content $_ -Raw }) -join "`n"
    $imgMatches = [regex]::Matches($combinedTex, '\\includegraphics(?:\[[^\]]*\])?\{([^}]+)\}')
    $imgSet = New-Object System.Collections.Generic.HashSet[string]
    foreach ($m in $imgMatches) { [void]$imgSet.Add($m.Groups[1].Value) }
    foreach ($rel in ($imgSet | Sort-Object)) {
      $full = Join-Path (Get-Location).Path ($rel -replace '/', '\')
      if (Test-Path $full) { $packFiles.Add($full) } else { Write-Warning "Missing image: $full" }
    }

    $root = (Get-Location).Path
    foreach ($full in $packFiles) {
      $rel = $full.Substring($root.Length + 1).Replace('\', '/')
      [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
        $zip, $full, $rel, [System.IO.Compression.CompressionLevel]::Optimal
      ) | Out-Null
    }
    $zip.Dispose()

    $zRead = [System.IO.Compression.ZipFile]::OpenRead($OutputZip)
    $cnt = $zRead.Entries.Count
    $bs = ($zRead.Entries | Where-Object { $_.FullName -match '\\' }).Count
    $zRead.Dispose()
    Write-Output "ZIP_ENTRIES:$cnt BACKSLASH_ENTRIES:$bs"
  }
} finally {
  Pop-Location
}
