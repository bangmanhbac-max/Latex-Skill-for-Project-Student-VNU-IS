$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceSkill = Join-Path $ScriptDir "vnuis-latex-report"
$TargetRoot = Join-Path $env:USERPROFILE ".gemini\config\skills"
$TargetSkill = Join-Path $TargetRoot "vnuis-latex-report"

if (-not (Test-Path $SourceSkill)) {
  throw "Khong tim thay thu muc nguon skill tai: $SourceSkill"
}

New-Item -ItemType Directory -Force -Path $TargetRoot | Out-Null
if (Test-Path $TargetSkill) {
  Remove-Item -Recurse -Force $TargetSkill
}
Copy-Item -Recurse -Force $SourceSkill $TargetSkill

Write-Host "[OK] Da cai dat thanh cong Skill 'vnuis-latex-report' vao:" -ForegroundColor Green
Write-Host "     $TargetSkill"
Write-Host "Mo Antigravity o bat ky du an nao va nhan yeu cau viet bao cao LaTeX de su dung ngay."
