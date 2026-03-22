param(
  [Parameter(Mandatory=$true)]
  [string]$Rule,
  [string]$Source = 'manual promotion',
  [string]$MemoryDir = "$env:USERPROFILE\.codex\memories"
)

$ErrorActionPreference = 'Stop'
$target = Join-Path $MemoryDir 'ACTIVE.md'
if (-not (Test-Path $target)) {
  throw "ACTIVE.md not found: $target"
}

$content = Get-Content -Raw $target
$matches = [regex]::Matches($content, '\[ACT-(\d{3})\]')
$next = 1
if ($matches.Count -gt 0) {
  $max = ($matches | ForEach-Object { [int]$_.Groups[1].Value } | Measure-Object -Maximum).Maximum
  $next = $max + 1
}
$actId = 'ACT-{0}' -f $next.ToString('000')
$date = Get-Date -Format 'yyyy-MM-dd'

$block = @"
- [$actId] $Rule
  Source: $Source ($date)
"@

$anchor = '## Maintenance Rules'
if ($content -match [regex]::Escape($anchor)) {
  $newContent = $content -replace [regex]::Escape($anchor), ($block + "`r`n" + $anchor)
  Set-Content -Path $target -Value $newContent -Encoding UTF8
} else {
  Add-Content -Path $target -Value ("`r`n## Always Apply`r`n" + $block) -Encoding UTF8
}

Write-Output "Promoted $actId -> $target"
