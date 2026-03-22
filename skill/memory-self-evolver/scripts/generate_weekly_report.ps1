param(
  [string]$MemoryDir = "$env:USERPROFILE\.codex\memories",
  [string]$OutputDir = ""
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($OutputDir)) {
  $OutputDir = Join-Path $MemoryDir 'reports'
}
New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null

$files = @{
  learning = Join-Path $MemoryDir 'LEARNINGS.md'
  error    = Join-Path $MemoryDir 'ERRORS.md'
  feature  = Join-Path $MemoryDir 'FEATURE_REQUESTS.md'
}

foreach ($kv in $files.GetEnumerator()) {
  if (-not (Test-Path $kv.Value)) {
    throw "Missing memory file: $($kv.Value)"
  }
}

$now = Get-Date
$weekStart = $now.Date.AddDays(-6)

function Parse-Entries {
  param(
    [string]$Path,
    [string]$Type
  )
  $text = Get-Content -Raw $Path
  $pattern = '(?ms)^## \[(?<id>[A-Z]+-\d{8}-\d{3})\] (?<title>.+?)\r?\n(?<body>.*?)(?=^## \[|\z)'
  $matches = [regex]::Matches($text, $pattern)
  $items = @()
  foreach ($m in $matches) {
    $id = $m.Groups['id'].Value
    $title = $m.Groups['title'].Value.Trim()
    $body = $m.Groups['body'].Value

    $logged = $null
    $priority = 'unknown'
    $status = 'unknown'

    $loggedMatch = [regex]::Match($body, '(?m)^\*\*Logged\*\*: (?<v>.+)$')
    if ($loggedMatch.Success) {
      $rawDate = $loggedMatch.Groups['v'].Value.Trim()
      try { $logged = [datetime]::Parse($rawDate) } catch { $logged = $null }
    }

    $priorityMatch = [regex]::Match($body, '(?m)^\*\*Priority\*\*: (?<v>.+)$')
    if ($priorityMatch.Success) { $priority = $priorityMatch.Groups['v'].Value.Trim() }

    $statusMatch = [regex]::Match($body, '(?m)^\*\*Status\*\*: (?<v>.+)$')
    if ($statusMatch.Success) { $status = $statusMatch.Groups['v'].Value.Trim() }

    $summary = ''
    $sumMatch = [regex]::Match($body, '(?ms)### Summary\r?\n(?<v>.*?)(?=\r?\n### |\z)')
    if ($sumMatch.Success) { $summary = $sumMatch.Groups['v'].Value.Trim() }

    $items += [pscustomobject]@{
      Type = $Type
      Id = $id
      Title = $title
      Logged = $logged
      Priority = $priority
      Status = $status
      Summary = $summary
    }
  }
  return $items
}

$all = @()
$all += Parse-Entries -Path $files.learning -Type 'learning'
$all += Parse-Entries -Path $files.error -Type 'error'
$all += Parse-Entries -Path $files.feature -Type 'feature'

$weekItems = @($all | Where-Object { $_.Logged -ne $null -and $_.Logged -ge $weekStart -and $_.Logged -le $now })

$learnCount = @($weekItems | Where-Object { $_.Type -eq 'learning' }).Count
$errorCount = @($weekItems | Where-Object { $_.Type -eq 'error' }).Count
$featureCount = @($weekItems | Where-Object { $_.Type -eq 'feature' }).Count

$candidates = @($weekItems | Where-Object {
  ($_.Type -in @('learning','error')) -and
  ($_.Status -in @('pending','resolved')) -and
  ($_.Priority -in @('high','critical'))
} | Select-Object -First 5)

$topFeatures = @($weekItems | Where-Object {
  $_.Type -eq 'feature' -and $_.Status -eq 'pending'
} | Select-Object -First 5)

$reportName = 'weekly-report-{0}.md' -f $now.ToString('yyyy-MM-dd')
$reportPath = Join-Path $OutputDir $reportName

$lines = @()
$lines += "# Weekly Memory Report"
$lines += ""
$lines += "Generated: $($now.ToString('yyyy-MM-dd HH:mm:ss zzz'))"
$lines += "Window: $($weekStart.ToString('yyyy-MM-dd')) to $($now.ToString('yyyy-MM-dd'))"
$lines += ""
$lines += "## Files Read"
$lines += "- $($files.learning)"
$lines += "- $($files.error)"
$lines += "- $($files.feature)"
$lines += ""
$lines += "## Weekly Metrics"
$lines += "- Learnings: $learnCount"
$lines += "- Errors: $errorCount"
$lines += "- Feature requests: $featureCount"
$lines += "- Total: $($weekItems.Count)"
$lines += ""
$lines += "## Promotion Candidates"
if ($candidates.Count -eq 0) {
  $lines += "- None"
} else {
  foreach ($c in $candidates) {
    $lines += "- [$($c.Id)] $($c.Title) | $($c.Type) | priority=$($c.Priority) | status=$($c.Status)"
  }
}
$lines += ""
$lines += "## Top Feature Gaps"
if ($topFeatures.Count -eq 0) {
  $lines += "- None"
} else {
  foreach ($f in $topFeatures) {
    $lines += "- [$($f.Id)] $($f.Title) | priority=$($f.Priority)"
  }
}
$lines += ""
$lines += "## Suggested Actions Next Week"
$lines += "- Review promotion candidates and move only stable cross-task rules into ACTIVE.md."
$lines += "- Pick top 1-2 pending feature gaps and convert them into scripts or a new skill."
$lines += "- Merge duplicates and update stale statuses in raw memory files."

[System.IO.File]::WriteAllText($reportPath, ($lines -join "`r`n"), (New-Object System.Text.UTF8Encoding($false)))
Write-Output "Weekly report generated: $reportPath"
