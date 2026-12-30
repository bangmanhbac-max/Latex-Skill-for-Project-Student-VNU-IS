$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceSkill = Join-Path $ScriptDir "vnuis-latex-report"
$SourceRule = Join-Path $ScriptDir "rules\vnuis-latex-report.md"

$TargetSkillRoot = Join-Path $env:USERPROFILE ".gemini\config\skills"
$TargetSkill = Join-Path $TargetSkillRoot "vnuis-latex-report"
$TargetRuleRoot = Join-Path $env:USERPROFILE ".gemini\config\rules"
$TargetRule = Join-Path $TargetRuleRoot "vnuis-latex-report.md"

if (-not (Test-Path $SourceSkill)) {
  throw "Khong tim thay thu muc nguon skill tai: $SourceSkill"
}

New-Item -ItemType Directory -Force -Path $TargetSkillRoot, $TargetRuleRoot | Out-Null
if (Test-Path $TargetSkill) {
  Remove-Item -Recurse -Force $TargetSkill
}
Copy-Item -Recurse -Force $SourceSkill $TargetSkill
if (Test-Path $SourceRule) {
  Copy-Item -Force $SourceRule $TargetRule
}

Write-Host "[OK] Da cai dat thanh cong Skill va Global Rule 'vnuis-latex-report':" -ForegroundColor Green
Write-Host "     Skill: $TargetSkill"
Write-Host "     Rule:  $TargetRule"
Write-Host "Mo Antigravity o bat ky du an nao, go @vnuis-latex-report hoac nhan yeu cau viet bao cao LaTeX de dung ngay."
