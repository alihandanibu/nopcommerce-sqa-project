# IT 3006 - Append verified manual evidence to existing BH-06 and BH-07 rows.
# Do not overwrite previously entered results, dates, or notes.
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$csv = Join-Path $repo 'bugs\targeted-exploration-log.csv'
$note = Join-Path $repo 'bugs\BH-06-BH-07-execution-notes.md'
if (-not (Test-Path -LiteralPath $csv -PathType Leaf)) { throw "CSV not found: $csv" }
if (-not (Test-Path -LiteralPath $note -PathType Leaf)) { throw "Notes file missing: $note" }
$needed = @(
    'bugs\evidence\BH-06_display9_20261119.png',
    'bugs\evidence\BH-06_display3_20261119.png',
    'bugs\evidence\BH-07_compare_after_remove_20261119.png'
)
foreach ($rel in $needed) {
    if (-not (Test-Path -LiteralPath (Join-Path $repo $rel) -PathType Leaf)) {
        throw "Required screenshot not found: $rel"
    }
}
$rows = @(Import-Csv -LiteralPath $csv)
if ($rows.Count -eq 0) { throw 'CSV contains no records.' }
$expectedColumns = @('ID','Execution date/time','Browser/version','Starting state','Action/input','Expected result','Actual result','Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)','Screenshot path','Reproduced how many times','Confirmed defect ID')
foreach ($column in $expectedColumns) {
    if ($null -eq $rows[0].PSObject.Properties[$column]) { throw "CSV missing expected column: $column" }
}
foreach ($id in @('BH-06','BH-07')) {
    if (@($rows | Where-Object { $_.ID -eq $id }).Count -ne 1) { throw "Expected exactly one $id row." }
}
# Backup outside Git working tree before editing evidence.
$backupDir = Join-Path $env:USERPROFILE 'Desktop\sqa-csv-backups'
New-Item -Path $backupDir -ItemType Directory -Force | Out-Null
$backupFile = Join-Path $backupDir ('targeted-exploration-log_' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff') + '.csv')
Copy-Item -LiteralPath $csv -Destination $backupFile -ErrorAction Stop
Write-Host "Backup saved: $backupFile"
function Set-IfBlank {
    param([psobject]$Row,[string]$Column,[string]$NewValue)
    $oldValue = [string]$Row.PSObject.Properties[$Column].Value
    if ([string]::IsNullOrWhiteSpace($oldValue)) {
        $Row.PSObject.Properties[$Column].Value = $NewValue
    }
    elseif ($oldValue -ne $NewValue) {
        Write-Warning "$($Row.ID): Preserved existing [$Column] rather than overwriting it."
    }
}
$bh06 = @($rows | Where-Object { $_.ID -eq 'BH-06' })[0]
$bh07 = @($rows | Where-Object { $_.ID -eq 'BH-07' })[0]
$commonDate = '2026-11-19 (time not recorded)'
$commonBrowser = 'Google Chrome (version not recorded); Windows (version not verified)'
$updates = @(
    @{ Row=$bh06; Values=@{
        'Execution date/time'=$commonDate
        'Browser/version'=$commonBrowser
        'Starting state'='Notebooks category; 6 displayed products available'
        'Action/input'='Price Low to High; Display 9; Display 3; visit page 2'
        'Expected result'='At most selected page size displayed; ascending price order retained across pages'
        'Actual result'='6 of 6 shown for page size 9; 3 shown for page size 3; tester confirmed remaining 3 on page 2, still ascending'
        'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'='PASS'
        'Screenshot path'='bugs/evidence/BH-06_display3_20261119.png'
        'Reproduced how many times'='1 manual execution; page 2 confirmed by tester but not shown in supplied screenshot'
        'Confirmed defect ID'='N/A'
    }}
    @{ Row=$bh07; Values=@{
        'Execution date/time'=$commonDate
        'Browser/version'=$commonBrowser
        'Starting state'='Notebooks category; initial compare-list contents not independently recorded'
        'Action/input'='Add two notebooks to compare list; remove one; inspect remaining notebook'
        'Expected result'='Both appear after adding; removing one retains the other'
        'Actual result'='Tester confirmed successful add/remove flow; screenshot shows Asus Laptop remaining in Compare products'
        'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'='PASS'
        'Screenshot path'='bugs/evidence/BH-07_compare_after_remove_20261119.png'
        'Reproduced how many times'='1 manual execution reported; final state captured in screenshot'
        'Confirmed defect ID'='N/A'
    }}
)
foreach ($update in $updates) {
    foreach ($column in $update.Values.Keys) {
        Set-IfBlank -Row $update.Row -Column $column -NewValue $update.Values[$column]
    }
}
$rows | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
Write-Host 'Saved BH-06 / BH-07 without replacing non-empty fields.' -ForegroundColor Green
$rows | Where-Object { $_.ID -in @('BH-06','BH-07') } | Select-Object ID,'Execution date/time','Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)','Screenshot path' | Format-Table -AutoSize
Write-Host 'Review new evidence note: bugs\BH-06-BH-07-execution-notes.md'
