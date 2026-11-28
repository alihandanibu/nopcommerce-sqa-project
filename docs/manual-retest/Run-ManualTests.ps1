# Guided human execution of the already-documented 15 manual test cases.
# This script does not perform the browser checks or mark cases PASS by itself.
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$caseDir = Join-Path $repoRoot 'docs\manual-test-cases'
$csv = Join-Path $PSScriptRoot 'execution-log.csv'
$evidenceDir = Join-Path $PSScriptRoot 'evidence'
New-Item -ItemType Directory -Path $evidenceDir -Force | Out-Null
if (-not (Test-Path $csv)) { throw "Missing execution log: $csv. Apply the SQA manual patch in the original repository." }
$rows = @(Import-Csv -LiteralPath $csv)
if ($rows.Count -ne 15) { throw "Expected 15 rows in execution log, found $($rows.Count)." }

Write-Host "`n=== SQA Manual Re-execution ===" -ForegroundColor Cyan
Write-Host "Original PASS narratives remain unchanged; new results are stored in $csv."
Write-Host "You must follow every test step yourself in the browser before recording a status."
Write-Host "Do not record passwords, tokens, full private emails, or personal data in evidence."
Write-Host 'If app does not work, use BLOCKED or FAIL as appropriate, not PASS.'
Write-Host "`nScreenshot directory: $evidenceDir" -ForegroundColor Cyan
$browser = Read-Host 'Browser and version (example: Chrome 156; check browser About page)'
if ([string]::IsNullOrWhiteSpace($browser)) { $browser = 'Not recorded' }
$osName = Read-Host 'Operating system (example: Windows 11)'
if ([string]::IsNullOrWhiteSpace($osName)) { $osName = 'Not recorded' }

foreach ($row in $rows) {
    $id = $row.ID
    $caseFile = Join-Path $caseDir "$id.md"
    if (-not (Test-Path $caseFile)) { throw "Missing test case: $caseFile" }
    if ($row.'Status (PASS/FAIL/BLOCKED)' -in @('PASS','FAIL','BLOCKED')) {
        $redo = (Read-Host "$id already has a recorded result ($($row.'Status (PASS/FAIL/BLOCKED)')). Re-run and overwrite it? [y/N]").Trim().ToLowerInvariant()
        if ($redo -ne 'y') { continue }
    }

    Write-Host "`n=======================================================" -ForegroundColor Cyan
    Write-Host "$id : $($row.'Test case')" -ForegroundColor Yellow
    Write-Host "=======================================================`n" -ForegroundColor Cyan
    Get-Content -LiteralPath $caseFile -Encoding UTF8 | Select-Object -First 34 | ForEach-Object { Write-Host $_ }
    Write-Host "`nTip: Clear cart when this case requires an empty cart. TC-MAN-14 creates a new test account; TC-MAN-15 logs in with it."
    $open = (Read-Host 'Open http://localhost:8081/ in your browser now? [Y/n]').Trim().ToLowerInvariant()
    if ($open -ne 'n') { Start-Process 'http://localhost:8081/' }
    Write-Host "Manually perform EVERY step above and observe ACTUAL behavior."
    Write-Host "Take screenshot: Win+Shift+S, save as docs\manual-retest\evidence\${id}_YYYYMMDD_HHMMSS.png"
    Read-Host 'Press Enter ONLY AFTER you have attempted the steps and checked the results' | Out-Null

    do {
        $status = (Read-Host 'Actual status [PASS/FAIL/BLOCKED] (or SKIP)').Trim().ToUpperInvariant()
    } while ($status -notin @('PASS','FAIL','BLOCKED','SKIP'))
    if ($status -eq 'SKIP') { Write-Host "$id left unrecorded."; continue }

    do {
        $observed = (Read-Host 'What did you actually observe? State concrete text / quantity / page, without secrets').Trim()
    } while ([string]::IsNullOrWhiteSpace($observed))

    $fileName = (Read-Host "Screenshot filename inside evidence\ (press Enter if not available)").Trim()
    $evidence = ''
    if ($fileName) {
        $fileName = Split-Path $fileName -Leaf
        $candidate = Join-Path $evidenceDir $fileName
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            $evidence = "docs/manual-retest/evidence/$fileName"
        } else {
            Write-Warning "Screenshot was not found at: $candidate. The evidence field will stay empty."
        }
    }
    $note = (Read-Host 'Optional test notes / sanitized test data / reason if blocked').Trim()
    $bug = (Read-Host 'Confirmed bug ID (or Enter for N/A)').Trim()
    if ([string]::IsNullOrWhiteSpace($bug)) { $bug='N/A' }

    $now = Get-Date
    $row.'Execution date (YYYY-MM-DD)' = $now.ToString('yyyy-MM-dd')
    $row.'Execution time and timezone' = "$($now.ToString('HH:mm:ss')) $((Get-TimeZone).Id)"
    $row.'Browser and version' = $browser
    $row.'Operating system' = $osName
    $row.'Observed result' = $observed
    $row.'Status (PASS/FAIL/BLOCKED)' = $status
    $row.'Evidence screenshot path' = $evidence
    $row.'Bug ID / N/A' = $bug
    $row.'Notes / test data (sanitized)' = $note

    # Preserve original row order and write immediately after each human-confirmed result.
    $rows | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
    Write-Host "Saved $id as $status at $($now.ToString('yyyy-MM-dd HH:mm:ss'))" -ForegroundColor Green
    if (-not $evidence) { Write-Warning 'No screenshot linked: this evidence limitation must remain visible.' }
}
Write-Host "`nManual log: $csv"
& (Join-Path $PSScriptRoot 'Check-ManualResults.ps1')
