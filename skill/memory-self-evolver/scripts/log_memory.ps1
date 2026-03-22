param(
  [Parameter(Mandatory=$true)]
  [ValidateSet('learning','error','feature')]
  [string]$Type,

  [Parameter(Mandatory=$true)]
  [string]$Title,

  [Parameter(Mandatory=$true)]
  [string]$Summary,

  [string]$Details = '',
  [ValidateSet('low','medium','high','critical')]
  [string]$Priority = 'medium',
  [string]$SuggestedAction = '',
  [string]$Tags = '',
  [string]$MemoryDir = "$env:USERPROFILE\.codex\memories"
)

$ErrorActionPreference = 'Stop'
$today = Get-Date -Format 'yyyyMMdd'
$isoTs = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ssK')

switch ($Type) {
  'learning' { $target = Join-Path $MemoryDir 'LEARNINGS.md'; $prefix='LRN' }
  'error'    { $target = Join-Path $MemoryDir 'ERRORS.md'; $prefix='ERR' }
  'feature'  { $target = Join-Path $MemoryDir 'FEATURE_REQUESTS.md'; $prefix='FEAT' }
}

if (-not (Test-Path $target)) {
  throw "Target file not found: $target"
}

$content = Get-Content -Raw $target
$matches = [regex]::Matches($content, "\[$prefix-$today-(\d{3})\]")
$next = 1
if ($matches.Count -gt 0) {
  $max = ($matches | ForEach-Object { [int]$_.Groups[1].Value } | Measure-Object -Maximum).Maximum
  $next = $max + 1
}
$id = '{0}-{1}-{2}' -f $prefix, $today, ($next.ToString('000'))

if ([string]::IsNullOrWhiteSpace($SuggestedAction)) {
  $SuggestedAction = 'Review and decide promotion in nightly refinement.'
}
if ([string]::IsNullOrWhiteSpace($Tags)) {
  $Tags = 'manual-log'
}

$entry = @"

## [$id] $Title
**Logged**: $isoTs
**Priority**: $Priority
**Status**: pending

### Summary
$Summary

### Details
$Details

### Suggested Action
$SuggestedAction

### Metadata
- Source: manual
- Tags: $Tags
"@

Add-Content -Path $target -Value $entry -Encoding UTF8
Write-Output "Logged $id -> $target"
