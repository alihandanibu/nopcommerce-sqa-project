$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$csv = Join-Path $PSScriptRoot 'execution-log.csv'
$rows = @(Import-Csv -LiteralPath $csv)
Write-Host "=== Manual re-test status ==="
Write-Host "Cases: $($rows.Count)"
foreach ($status in @('PASS','FAIL','BLOCKED')) {
  $n = @($rows | Where-Object { $_.'Status (PASS/FAIL/BLOCKED)' -eq $status }).Count
  Write-Host "${status}: $n"
}
$pending = @($rows | Where-Object { $_.'Status (PASS/FAIL/BLOCKED)' -notin @('PASS','FAIL','BLOCKED') })
Write-Host "PENDING: $($pending.Count)"
$missingDate = @($rows | Where-Object { $_.'Status (PASS/FAIL/BLOCKED)' -in @('PASS','FAIL','BLOCKED') -and -not $_.'Execution date (YYYY-MM-DD)' })
$missingEvidence = @($rows | Where-Object {
  $_.'Status (PASS/FAIL/BLOCKED)' -in @('PASS','FAIL','BLOCKED') -and (
    -not $_.'Evidence screenshot path' -or
    -not (Test-Path -LiteralPath (Join-Path $root ($_.'Evidence screenshot path')) -PathType Leaf)
  )
})
Write-Host "Recorded results without dates: $($missingDate.Count)"
Write-Host "Recorded results missing valid screenshot paths: $($missingEvidence.Count)"
if ($pending.Count) { Write-Host "Not yet tested: $($pending.ID -join ', ')" }
if ($missingEvidence.Count) { Write-Host "Missing screenshots: $($missingEvidence.ID -join ', ')" }
if ($pending.Count -or $missingDate.Count -or $missingEvidence.Count) { Write-Warning 'Manual evidence is still incomplete.'; return }
Write-Host 'Log and screenshot path checks are complete. This does not verify the truth of human observations.' -ForegroundColor Green
