# IT 3006 - BH-09 wishlist manual-test evidence recorder.
# Run in the nopcommerce-sqa-project root after saving two screenshots in Downloads:
# BH-09-wishlist-added.png and BH-09-wishlist-removed.png
# Does not edit application code or delete original screenshots.
param(
    [string]$AddedPath = '',
    [string]$RemovedPath = ''
)
$ErrorActionPreference = 'Stop'
$repo = (Get-Location).Path
$csv = Join-Path $repo 'bugs\targeted-exploration-log.csv'
$evidenceDir = Join-Path $repo 'bugs\evidence'
$downloads = Join-Path $env:USERPROFILE 'Downloads'

if (-not (Test-Path -LiteralPath (Join-Path $repo 'package.json') -PathType Leaf)) {
    throw 'Navigate to the nopcommerce-sqa-project root before running this script.'
}
if (-not (Test-Path -LiteralPath $csv -PathType Leaf)) {
    throw "Targeted exploration CSV does not exist: $csv"
}

function Get-Photo {
    param([string]$Provided,[string]$Kind)
    if (-not [string]::IsNullOrWhiteSpace($Provided)) {
        if (-not (Test-Path -LiteralPath $Provided -PathType Leaf)) {
            throw "Image not found: $Provided"
        }
        $item = Get-Item -LiteralPath $Provided
        if ($item.Extension.ToLowerInvariant() -notin @('.png','.jpg','.jpeg')) {
            throw "Unsupported image format: $($item.Extension)"
        }
        return $item
    }

    $expectedBase = "BH-09-wishlist-$Kind"
    $photos = @(Get-ChildItem -LiteralPath $downloads -File |
        Where-Object { $_.Extension.ToLowerInvariant() -in @('.png','.jpg','.jpeg') })
    $matches = @($photos | Where-Object { $_.BaseName -match "^$([regex]::Escape($expectedBase))( \(\d+\))?$" } |
        Sort-Object LastWriteTime -Descending)
    if ($matches.Count -eq 0) {
        Write-Host "Couldn't find '$expectedBase' in Downloads. Possible files:"
        $photos | Where-Object { $_.Name -match 'wishlist|BH-09' } | Select-Object Name | Format-Table -AutoSize
        throw "Save '$expectedBase.png' in Downloads or specify -$($Kind.Substring(0,1).ToUpper()+$Kind.Substring(1))Path with the full path."
    }
    if ($matches.Count -gt 1) {
        Write-Host "Multiple photos matched $expectedBase. Most recently changed: $($matches[0].Name)"
    }
    return $matches[0]
}

$sourceAdded = Get-Photo -Provided $AddedPath -Kind 'added'
$sourceRemoved = Get-Photo -Provided $RemovedPath -Kind 'removed'
if ($sourceAdded.FullName -eq $sourceRemoved.FullName) { throw 'Added and removed screenshots must be different files.' }

$rows = @(Import-Csv -LiteralPath $csv)
if ($rows.Count -eq 0) { throw 'CSV file is empty.' }
$required = @('ID','Execution date/time','Browser/version','Starting state','Action/input','Expected result','Actual result','Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)','Screenshot path','Reproduced how many times','Confirmed defect ID')
foreach ($col in $required) {
    if ($null -eq $rows[0].PSObject.Properties[$col]) { throw "CSV column missing: $col" }
}
$existing = @($rows | Where-Object { $_.ID -eq 'BH-09' })
if ($existing.Count -gt 1) { throw 'BH-09 appears more than once in the CSV; inspect manually.' }
if ($existing.Count -eq 1) {
    $record = $existing[0]
    $previous = [string]$record.'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'
    if (-not [string]::IsNullOrWhiteSpace($previous) -and $previous -ne 'PASS') {
        throw "BH-09 already has a conflicting verdict ($previous); inspect it manually."
    }
} else {
    $newValues = [ordered]@{}
    foreach ($property in $rows[0].PSObject.Properties) { $newValues[$property.Name] = '' }
    $newValues['ID'] = 'BH-09'
    $record = [pscustomobject]$newValues
    $rows = @($rows) + @($record)
}

New-Item -ItemType Directory -Path $evidenceDir -Force | Out-Null
$filenameAdded = 'BH-09-wishlist-added_20261119' + $sourceAdded.Extension.ToLowerInvariant()
$filenameRemoved = 'BH-09-wishlist-removed_20261119' + $sourceRemoved.Extension.ToLowerInvariant()
$targetAdded = Join-Path $evidenceDir $filenameAdded
$targetRemoved = Join-Path $evidenceDir $filenameRemoved

function Copy-IfSafe {
    param([System.IO.FileInfo]$Source,[string]$Destination)
    if (Test-Path -LiteralPath $Destination) {
        $a = (Get-FileHash -LiteralPath $Source.FullName -Algorithm SHA256).Hash
        $b = (Get-FileHash -LiteralPath $Destination -Algorithm SHA256).Hash
        if ($a -ne $b) { throw "Different image already exists at $Destination. Review it before replacing." }
        Write-Host "Already present, identical: $Destination"
    } else {
        Copy-Item -LiteralPath $Source.FullName -Destination $Destination -ErrorAction Stop
        Write-Host "Copied: $($Source.Name) -> $Destination"
    }
}
Copy-IfSafe -Source $sourceAdded -Destination $targetAdded
Copy-IfSafe -Source $sourceRemoved -Destination $targetRemoved

# Make a backup outside the Git repository before changing the CSV.
$backups = Join-Path $env:USERPROFILE 'Desktop\sqa-csv-backups'
New-Item -ItemType Directory -Path $backups -Force | Out-Null
$backupPath = Join-Path $backups ('targeted-exploration-log_' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff') + '.csv')
Copy-Item -LiteralPath $csv -Destination $backupPath -ErrorAction Stop
Write-Host "CSV backup: $backupPath"

$updates = @{
    'Execution date/time' = '2026-11-19 (time not recorded)'
    'Browser/version' = 'Google Chrome (exact version not recorded); Windows'
    'Starting state' = 'Authenticated Test Student; Wishlist page; Apple MacBook Pro added to wishlist'
    'Action/input' = 'Open Wishlist after adding Apple MacBook Pro; refresh with Ctrl+R; remove product'
    'Expected result' = 'Added product persists after refresh; removing it results in empty Wishlist'
    'Actual result' = 'Tester reports persistence after refresh. Added-state screenshot shows one Apple MacBook Pro row, quantity 2, total $3,600; after removal screenshot shows Wishlist (0) and empty-list message.'
    'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)' = 'PASS'
    'Screenshot path' = "bugs/evidence/{{ADDED}}; bugs/evidence/{{REMOVED}}"
    'Reproduced how many times' = '1 manual execution reported'
    'Confirmed defect ID' = 'N/A'
}
foreach ($key in $updates.Keys) {
    $old = [string]$record.PSObject.Properties[$key].Value
    if ([string]::IsNullOrWhiteSpace($old)) {
        $record.PSObject.Properties[$key].Value = $updates[$key]
    } elseif ($old -ne $updates[$key]) {
        Write-Warning "BH-09: existing $key was left unchanged; inspect manually if necessary."
    }
}
$rows | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8

$noteFile = Join-Path $repo 'bugs\BH-09-execution-notes.md'
if (-not (Test-Path -LiteralPath $noteFile)) {
    $md = @'
# BH-09 - Wishlist add, refresh and remove

- **SUT:** nopCommerce 4.90.8, local http://localhost:8081/
- **Execution date:** 2026-11-19 (time not recorded)
- **Environment:** Google Chrome on Windows (exact versions not recorded)
- **Type:** Exploratory functional test; state transition and persistence
- **Verdict:** **PASS**, from tester-reported execution and saved screenshots
- **Confirmed defect:** None

## Actions, expected and observed results

1. While authenticated as Test Student, add Apple MacBook Pro to the Wishlist.
   - Expected: the product appears in the Wishlist.
   - Observed: the saved screenshot shows one Apple MacBook Pro row with quantity **2** and line total **$3,600.00**. The `Wishlist (2)` badge represents quantity, not necessarily two distinct products.
   - Evidence: [wishlist with product](evidence/{{ADDED}}).
2. Refresh the Wishlist page using `Ctrl + R`.
   - Expected: the product persists after reload.
   - Observed: the tester reports that the product remained visible; no separate before/after refresh pair is available.
3. Remove the product from the Wishlist.
   - Expected: product removed; Wishlist is empty.
   - Observed: the saved screenshot shows `Wishlist (0)` and the message *The wishlist is empty!*
   - Evidence: [empty wishlist](evidence/{{REMOVED}}).

## Interpretation and limits

This is a positive exploratory test outcome, **not a nopCommerce defect report**. The screenshots independently show the product-present and empty states. The refresh step is a tester-reported observation and is not independently proven by the two static screenshots. No login credentials or passwords are stored here.
'@
    $md = $md.Replace('{{ADDED}}', $filenameAdded).Replace('{{REMOVED}}', $filenameRemoved)
    Set-Content -LiteralPath $noteFile -Value $md -Encoding UTF8
    Write-Host "Created: $noteFile"
} else {
    Write-Warning 'BH-09 note already exists; preserved without overwriting.'
}

Write-Host "`n--- Results and screenshot checks ---"
$after = @(Import-Csv -LiteralPath $csv)
foreach ($id in @('BH-06','BH-07','BH-08','BH-09')) {
    $found = @($after | Where-Object { $_.ID -eq $id })
    if ($found.Count -ne 1) { Write-Warning "$id missing or duplicated"; continue }
    $r = $found[0]
    $refs = @(([string]$r.'Screenshot path') -split '\s*;\s*' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
    $present = $refs.Count -gt 0
    foreach ($ref in $refs) {
        if (-not (Test-Path -LiteralPath (Join-Path $repo $ref.Replace('/','\')) -PathType Leaf)) { $present = $false }
    }
    $verdict = [string]$r.'Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'
    Write-Host ("{0}: {1}; screenshots={2}; all files exist={3}" -f $id, $(if ($verdict) {$verdict} else {'NOT RECORDED'}), $refs.Count, $present)
}

$manualDir = Join-Path $repo 'docs\manual-retest\evidence'
$manualImages = @(Get-ChildItem -LiteralPath $manualDir -Filter 'TC-MAN-*.png' -File -ErrorAction SilentlyContinue)
Write-Host "Manual regression screenshots: $($manualImages.Count)/15"
Write-Host 'Complete: Downloads originals retained, existing CSV entries preserved.'
