# IT 3006 - Record verified BH-08 evidence without overwriting originals.
# Run from C:\Users\<user>\Desktop\nopcommerce-sqa-project in PowerShell.
$ErrorActionPreference = 'Stop'
$repo = (Get-Location).Path
$csv = Join-Path $repo 'bugs\targeted-exploration-log.csv'
$evidence = Join-Path $repo 'bugs\evidence'
$downloads = Join-Path $env:USERPROFILE 'Downloads'

if (-not (Test-Path -LiteralPath (Join-Path $repo 'package.json'))) {
    throw 'Open PowerShell in the nopcommerce-sqa-project root first.'
}
if (-not (Test-Path -LiteralPath $csv -PathType Leaf)) {
    throw "Missing CSV: $csv. Apply the SQA safe patch before continuing."
}
if (-not (Test-Path -LiteralPath $downloads -PathType Container)) {
    throw "Downloads folder not found: $downloads"
}

# Locate screenshot files by base name, regardless of PNG/JPG extension.
$extensions = @('.png','.jpg','.jpeg','.webp')
$pictures = @(Get-ChildItem -LiteralPath $downloads -File | Where-Object { $extensions -contains $_.Extension.ToLowerInvariant() })
$successful = @($pictures | Where-Object { $_.BaseName -match '^(uspjesni|usjesni|uspijesni)[ _-]*login( \(\d+\))?$' } | Sort-Object LastWriteTime -Descending)
$unsuccessful = @($pictures | Where-Object { $_.BaseName -match '^(neuspjesni|neuspijesni)[ _-]*login( \(\d+\))?$' } | Sort-Object LastWriteTime -Descending)
if ($successful.Count -eq 0 -or $unsuccessful.Count -eq 0) {
    Write-Host 'Available matching files in Downloads:'
    $pictures | Where-Object { $_.Name -match 'login' } | Select-Object Name | Format-Table -AutoSize
    throw 'Could not find both images named usjesnilogin/uspjesnilogin and neuspjesnilogin. Check the names and extensions.'
}
$srcGood = $successful[0]
$srcBad = $unsuccessful[0]

$rows = @(Import-Csv -LiteralPath $csv)
$columns = @('ID','Execution date/time','Browser/version','Starting state','Action/input','Expected result','Actual result','Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)','Screenshot path','Reproduced how many times','Confirmed defect ID')
if ($rows.Count -eq 0) { throw 'CSV is empty.' }
foreach ($column in $columns) {
    if ($null -eq $rows[0].PSObject.Properties[$column]) { throw "Missing CSV column: $column" }
}
$match = @($rows | Where-Object { $_.ID -eq 'BH-08' })
if ($match.Count -ne 1) { throw 'Expected exactly one BH-08 row in the CSV.' }
$record = $match[0]
$previousVerdict = [string]$record.'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'
if (-not [string]::IsNullOrWhiteSpace($previousVerdict) -and $previousVerdict -ne 'PASS') {
    throw "BH-08 already has verdict $previousVerdict. Review manually instead of overwriting it."
}

New-Item -Path $evidence -ItemType Directory -Force | Out-Null
$date = '20261119'
$dstGood = Join-Path $evidence ("BH-08-valid-login_${date}" + $srcGood.Extension.ToLowerInvariant())
$dstBad = Join-Path $evidence ("BH-08-invalid-login_${date}" + $srcBad.Extension.ToLowerInvariant())
function Copy-ScreenshotSafely {
    param([System.IO.FileInfo]$Source,[string]$Destination)
    if (Test-Path -LiteralPath $Destination) {
        $oldHash = (Get-FileHash -LiteralPath $Destination -Algorithm SHA256).Hash
        $newHash = (Get-FileHash -LiteralPath $Source.FullName -Algorithm SHA256).Hash
        if ($oldHash -ne $newHash) { throw "Different file already exists: $Destination. Inspect before replacing." }
        Write-Host "Already copied: $Destination"
    } else {
        Copy-Item -LiteralPath $Source.FullName -Destination $Destination -ErrorAction Stop
        Write-Host "Copied: $($Source.Name) -> $Destination"
    }
}
Copy-ScreenshotSafely -Source $srcBad -Destination $dstBad
Copy-ScreenshotSafely -Source $srcGood -Destination $dstGood

# Back up CSV outside the repository; do not alter historical entries.
$backupFolder = Join-Path $env:USERPROFILE 'Desktop\sqa-csv-backups'
New-Item -ItemType Directory -Path $backupFolder -Force | Out-Null
$backup = Join-Path $backupFolder ('targeted-exploration-log_' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff') + '.csv')
Copy-Item -LiteralPath $csv -Destination $backup
Write-Host "CSV backup: $backup"
function Set-IfBlank {
    param([psobject]$Row,[string]$Column,[string]$Value)
    $old = [string]$Row.PSObject.Properties[$Column].Value
    if ([string]::IsNullOrWhiteSpace($old)) {
        $Row.PSObject.Properties[$Column].Value = $Value
    } elseif ($old -ne $Value) {
        Write-Warning "BH-08: left existing $Column unchanged; inspect it if necessary."
    }
}
$updates = @{
    'Execution date/time' = '2026-11-19 (time not recorded)'
    'Browser/version' = 'Google Chrome (version not recorded); Windows (version not verified)'
    'Starting state' = 'Existing Test Student account; login and authenticated account pages'
    'Action/input' = 'Attempt login with incorrect password; then use correct credentials and inspect My account'
    'Expected result' = 'Invalid password is rejected; correct login opens an authenticated session'
    'Actual result' = 'Tester reports unsuccessful login followed by successful login; screenshots show error and authenticated Customer info page'
    'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)' = 'PASS'
    'Screenshot path' = ('bugs/evidence/' + (Split-Path -Leaf $dstBad) + '; bugs/evidence/' + (Split-Path -Leaf $dstGood))
    'Reproduced how many times' = '1 manual negative attempt and 1 manual positive attempt reported'
    'Confirmed defect ID' = 'N/A'
}
foreach ($key in $updates.Keys) { Set-IfBlank -Row $record -Column $key -Value $updates[$key] }
$rows | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8

# Dedicated report describes exactly what was demonstrated. No password is written.
$notePath = Join-Path $repo 'bugs\BH-08-execution-notes.md'
if (-not (Test-Path -LiteralPath $notePath)) {
    $note = @"
# BH-08 - Login validation (exploratory test)

- SUT: nopCommerce 4.90.8 (http://localhost:8081/)
- Execution date: 2026-11-19 (time not recorded)
- Browser: Google Chrome (exact version not recorded)
- Tested account: Test Student (email and password intentionally omitted)
- Verdict: **PASS**, based on tester-reported execution and screenshots
- Confirmed defect: **None**

## Steps and results

1. Open the login page while logged out.
2. Submit the existing test account with an intentionally incorrect password.
   - Expected: login rejected; an error is shown.
   - Observed: the login page displayed an unsuccessful login / incorrect credentials message.
   - Evidence: [invalid login](evidence/$(Split-Path -Leaf $dstBad)).
3. Submit correct credentials.
   - Expected: authentication succeeds; account functions are available.
   - Observed: tester reported a successful login, and the Customer info page was accessible in the authenticated session.
   - Evidence: [authenticated Customer info](evidence/$(Split-Path -Leaf $dstGood)).

## Evidence limitations

The screenshots confirm the error state and the authenticated account page, but do not independently capture every click and input. The invalid-login image includes a browser password-manager popover; retaking it with the popover dismissed would provide clearer evidence. No real password is stored in this report.
"@
    Set-Content -LiteralPath $notePath -Value $note -Encoding UTF8
    Write-Host "Created: $notePath"
} else {
    Write-Warning "Note file already exists, left unchanged: $notePath"
}

Write-Host "`n--- Evidence check ---"
$checkRows = @(Import-Csv -LiteralPath $csv)
foreach ($id in @('BH-06','BH-07','BH-08')) {
    $items = @($checkRows | Where-Object { $_.ID -eq $id })
    if ($items.Count -ne 1) { Write-Warning "$id missing or duplicated"; continue }
    $item = $items[0]
    $v = [string]$item.'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'
    $refs = @(([string]$item.'Screenshot path') -split '\s*;\s*' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
    $allExist = $refs.Count -gt 0
    foreach ($ref in $refs) {
        $relativePath = $ref.Replace('/','\')
        if (-not (Test-Path -LiteralPath (Join-Path $repo $relativePath) -PathType Leaf)) { $allExist = $false }
    }
    Write-Host ("{0}: verdict={1}; screenshot links={2}; files exist={3}" -f $id, $(if ($v) { $v } else { 'NOT RECORDED' }), $refs.Count, $allExist)
}
$manualScreens = @(Get-ChildItem -LiteralPath (Join-Path $repo 'docs\manual-retest\evidence') -Filter 'TC-MAN-*.png' -File -ErrorAction SilentlyContinue)
Write-Host "Manual retest screenshots: $($manualScreens.Count)/15"
Write-Host "`nComplete. Original screenshots are still in Downloads; no files deleted."
