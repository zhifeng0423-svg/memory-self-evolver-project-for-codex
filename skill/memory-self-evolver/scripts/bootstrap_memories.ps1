param(
  [string]$MemoryDir = "$env:USERPROFILE\.codex\memories"
)

$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Path $MemoryDir -Force | Out-Null

$files = @('PROFILE.md','ACTIVE.md','LEARNINGS.md','ERRORS.md','FEATURE_REQUESTS.md')
foreach ($f in $files) {
  $p = Join-Path $MemoryDir $f
  if (-not (Test-Path $p)) {
    switch ($f) {
      'PROFILE.md' {
@"
# PROFILE

## User Role
- TBD

## Technical Level
- TBD

## Communication Preferences
- TBD

## Working Preferences
- TBD

## Last Updated
- $(Get-Date -Format 'yyyy-MM-dd')
"@ | Set-Content -Path $p -Encoding UTF8
      }
      'ACTIVE.md' {
@"
# ACTIVE

## Always Apply
- [ACT-001] 每次新任务开始前先读取 PROFILE.md 和 ACTIVE.md。
  Source: bootstrap

## Maintenance Rules
- Keep this file concise.

## Last Reviewed
- $(Get-Date -Format 'yyyy-MM-dd')
"@ | Set-Content -Path $p -Encoding UTF8
      }
      default {
        "# $($f.Replace('.md',''))`r`n" | Set-Content -Path $p -Encoding UTF8
      }
    }
  }
}

Write-Output "Memory bootstrap completed: $MemoryDir"
