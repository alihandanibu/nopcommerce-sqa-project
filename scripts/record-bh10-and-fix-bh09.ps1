# IT 3006: fix BH-09 screenshot references and record observed BH-10 validations.
# Run from nopcommerce-sqa-project root. Never alters earlier verdicts.
$ErrorActionPreference = 'Stop'
$repo = (Get-Location).Path
$csv = Join-Path $repo 'bugs\targeted-exploration-log.csv'
if (-not (Test-Path -LiteralPath $csv -PathType Leaf)) { throw "CSV not found: $csv" }
$requiredEvidence = @(
  'bugs/evidence/BH-09-wishlist-added_20261119.png',
  'bugs/evidence/BH-09-wishlist-removed_20261119.png',
  'bugs/evidence/BH-10-required-fields_20261119.png',
  'bugs/evidence/BH-10-invalid-email_20261119.png'
)
foreach ($p in $requiredEvidence) {
  $full = Join-Path $repo ($p.Replace('/','\'))
  if (-not (Test-Path -LiteralPath $full -PathType Leaf)) { throw "Evidence missing: $p" }
}
$rows = @(Import-Csv -LiteralPath $csv)
if ($rows.Count -eq 0) { throw 'CSV is empty' }
$fields = @('ID','Execution date/time','Browser/version','Starting state','Action/input','Expected result','Actual result','Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)','Screenshot path','Reproduced how many times','Confirmed defect ID')
foreach ($f in $fields) {
  if ($null -eq $rows[0].PSObject.Properties[$f]) { throw "Missing CSV column: $f" }
}
$bh09 = @($rows | Where-Object { $_.ID -eq 'BH-09' })
if ($bh09.Count -ne 1) { throw "Expected exactly one BH-09 row, found $($bh09.Count)" }
$expected09 = 'bugs/evidence/BH-09-wishlist-added_20261119.png; bugs/evidence/BH-09-wishlist-removed_20261119.png'
$old09 = [string]$bh09[0].'Screenshot path'
if ($old09 -ne $expected09) {
  if ($old09 -match '\{\{ADDED\}\}|\{\{REMOVED\}\}' -or [string]::IsNullOrWhiteSpace($old09)) {
    $bh09[0].'Screenshot path' = $expected09
  } else {
    throw "BH-09 already contains different evidence paths: $old09. Review manually before editing."
  }
}
$bh10 = @($rows | Where-Object { $_.ID -eq 'BH-10' })
if ($bh10.Count -gt 1) { throw 'BH-10 is duplicated; fix manually' }
if ($bh10.Count -eq 0) {
  $obj = [ordered]@{}
  foreach ($p in $rows[0].PSObject.Properties) { $obj[$p.Name] = '' }
  $obj['ID'] = 'BH-10'
  $r = [pscustomobject]$obj
  $rows = @($rows) + @($r)
} else { $r = $bh10[0] }
$values = @{
  'Execution date/time' = '2026-11-19 (time not recorded)'
  'Browser/version' = 'Google Chrome on Windows (exact version not recorded)'
  'Starting state' = 'Opened $25 Virtual Gift Card product page'
  'Action/input' = 'A: submit empty recipient fields; B: recipient name Test Recipient and recipient email invalid-email'
  'Expected result' = 'Required recipient fields and invalid email are rejected; gift card must not be added to cart'
  'Actual result' = 'A: validation banners Enter valid recipient name and Enter valid recipient email. B: Enter valid recipient email. Cart-state verification not yet recorded.'
  'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)' = 'OBSERVED'
  'Screenshot path' = 'bugs/evidence/BH-10-required-fields_20261119.png; bugs/evidence/BH-10-invalid-email_20261119.png'
  'Reproduced how many times' = '1 manual execution of each negative input'
  'Confirmed defect ID' = 'N/A'
}
foreach ($k in $values.Keys) {
  $current = [string]$r.PSObject.Properties[$k].Value
  if ([string]::IsNullOrWhiteSpace($current)) { $r.PSObject.Properties[$k].Value = $values[$k] }
  elseif ($current -ne $values[$k]) { Write-Warning "BH-10 preserved existing $k; inspect if needed" }
}
# Write only after all path/column/conflict checks have succeeded.
$backupDir = Join-Path $env:USERPROFILE 'Desktop\sqa-csv-backups'
New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
$backup = Join-Path $backupDir ('targeted-exploration-log_' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff') + '.csv')
Copy-Item -LiteralPath $csv -Destination $backup -ErrorAction Stop
$rows | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
Write-Host "Backup: $backup"
Write-Host 'BH-09 path repaired; BH-10 recorded as OBSERVED pending cart check.'
foreach ($id in @('BH-06','BH-07','BH-08','BH-09','BH-10')) {
  $entry = @($rows | Where-Object { $_.ID -eq $id })
  if ($entry.Count -ne 1) { Write-Warning "$id row missing or duplicated"; continue }
  $refs = @(([string]$entry[0].'Screenshot path') -split '\s*;\s*' | Where-Object { $_ })
  $okay = $refs.Count -gt 0
  foreach ($ref in $refs) {
    if (-not (Test-Path -LiteralPath (Join-Path $repo ($ref.Replace('/','\'))) -PathType Leaf)) { $okay=$false }
  }
  Write-Host ("{0}: {1}; screenshots={2}; files exist={3}" -f $id, $entry[0].'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)', $refs.Count, $okay)
}
