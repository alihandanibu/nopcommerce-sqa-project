# IT 3006 SQA: non-destructive local environment / evidence / test audit.
# Works in Windows PowerShell 5.1. Does not install, delete, stop or rebuild Docker containers.
# Writes an inspectable summary to docs/LOCAL-AUDIT-2026-11-28.md. Secrets are not printed.
param(
    [switch]$SkipTests,
    [switch]$RunApi,
    [switch]$SkipPhpUnit
)

$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $project
$db = 'sqa-review-4908-nopcommerce_database-1'
$web = 'sqa-review-4908-nopcommerce_web-1'
$reviewDatabase = 'nopcommerce_sqa_review_fresh'
$reviewUser = 'nopcommerce_sqa_review'
$reportPath = Join-Path $project 'docs/LOCAL-AUDIT-2026-11-28.md'
$script:results = New-Object 'System.Collections.Generic.List[object]'

function Record-Result {
    param([string]$Name, [string]$Status, [string]$Detail)
    $script:results.Add([pscustomobject]@{ Name=$Name; Status=$Status; Detail=$Detail })
    $color = if ($Status -eq 'PASS') { 'Green' } elseif ($Status -eq 'FAIL') { 'Red' } else { 'Yellow' }
    Write-Host ("[{0}] {1}: {2}" -f $Status, $Name, $Detail) -ForegroundColor $color
}

function Invoke-NativeCheck {
    param([string]$Name, [scriptblock]$Action)
    Write-Host ("`n--- {0} ---" -f $Name) -ForegroundColor Cyan
    try {
        & $Action
        $code = $LASTEXITCODE
        if ($null -ne $code -and $code -eq 0) {
            Record-Result $Name 'PASS' 'Command finished with exit code 0.'
        } else {
            Record-Result $Name 'FAIL' "Command exit code: $code"
        }
    }
    catch {
        Record-Result $Name 'FAIL' ("Command failed: " + $_.Exception.Message)
    }
}

function Test-LocalWeb {
    param([int]$Port, [switch]$RequireCatalog)
    $url = "http://localhost:$Port/"
    try {
        $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 45
        $final = $r.BaseResponse.ResponseUri.AbsoluteUri
        if ($r.StatusCode -ne 200) { throw "Unexpected HTTP $($r.StatusCode)" }
        if ($final -match '/install(?:[/?]|$)') { throw 'Still redirected to installation wizard.' }
        if ($RequireCatalog -and ($r.Content -notmatch 'Apple MacBook Pro' -or $r.Content -notmatch 'Build your own computer')) {
            throw 'Expected sample products not found in the HTML response.'
        }
        Record-Result "HTTP $Port" 'PASS' ("HTTP 200, final URL: " + $final)
        return $true
    }
    catch {
        Record-Result "HTTP $Port" 'FAIL' $_.Exception.Message
        return $false
    }
}

Write-Host "`nIT 3006 - DOCKER AND SUBMISSION AUDIT" -ForegroundColor Cyan
Write-Host "Local project: $project"
Write-Host 'Read-only Docker checks; no containers or databases will be reset.'

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Record-Result 'Docker available' 'FAIL' 'Docker CLI was not found.'
} else {
    try {
        $version = & docker info --format '{{.ServerVersion}}' 2>$null
        if ($LASTEXITCODE -ne 0 -or -not $version) { throw 'Docker Engine not available.' }
        Record-Result 'Docker available' 'PASS' "Docker Engine $version"
    } catch {
        Record-Result 'Docker available' 'FAIL' 'Start Docker Desktop and run the audit again.'
    }
}

$compose = Join-Path $project 'deployment/compose.review.yml'
$envFile = Join-Path $project 'deployment/.env'
$initSql = Join-Path $project 'deployment/postgres-init/01-citext.sql'
if ((Test-Path $compose) -and (Test-Path $envFile) -and (Test-Path $initSql)) {
    Invoke-NativeCheck 'Docker Compose configuration syntax' {
        & docker compose --env-file $envFile -f $compose config --quiet
    }
} else {
    Record-Result 'Docker Compose configuration syntax' 'FAIL' 'One of compose.review.yml, deployment/.env, or postgres-init/01-citext.sql is missing.'
}

if (Test-Path $envFile) {
    $ignore = & git check-ignore -- deployment/.env
    $ignored = ($LASTEXITCODE -eq 0 -and $ignore -match 'deployment/\.env')
    $tracked = @(& git ls-files -- deployment/.env)
    if ($ignored -and $tracked.Count -eq 0) {
        Record-Result 'Local database secrets excluded from Git' 'PASS' 'deployment/.env is ignored and not tracked.'
    } else {
        Record-Result 'Local database secrets excluded from Git' 'FAIL' 'Review gitignore/index immediately; do not push a credential file.'
    }
} else {
    Record-Result 'Local database secrets excluded from Git' 'FAIL' 'deployment/.env is missing.'
}

if (Get-Command docker -ErrorAction SilentlyContinue) {
    foreach ($item in @(@{ Name=$db; Label='Review PostgreSQL container' }, @{ Name=$web; Label='Review web container' }, @{ Name='nopcommerce490_web'; Label='Original 8081 web container' })) {
        $name = $item.Name
        $label = $item.Label
        try {
            $status = & docker inspect --format '{{.State.Status}}' $name 2>$null
            if ($LASTEXITCODE -eq 0 -and $status -eq 'running') {
                Record-Result $label 'PASS' 'Container running.'
            } else {
                Record-Result $label 'FAIL' "Status: $status"
            }
        } catch {
            Record-Result $label 'FAIL' 'Container not available.'
        }
    }
}

$originalWebOk = Test-LocalWeb -Port 8081
$reviewWebOk = Test-LocalWeb -Port 8082 -RequireCatalog

# Pass SQL on standard input: Windows PowerShell 5.1 may remove SQL quoted identifiers
# passed through docker exec ... psql -c. Never access DB secrets via command-line output.
$validationSql = @'
SELECT current_database() || '|' ||
       (SELECT COUNT(*) FROM pg_extension WHERE extname = 'citext') || '|' ||
       (SELECT COUNT(*) FROM pg_tables WHERE schemaname = 'public') || '|' ||
       (SELECT COUNT(*) FROM public."Product") || '|' ||
       (SELECT COUNT(*) FROM public."MigrationVersionInfo");
'@
try {
    $dbResponse = @($validationSql | & docker exec -i $db psql -X -v ON_ERROR_STOP=1 -U $reviewUser -d $reviewDatabase -At)
    if ($LASTEXITCODE -ne 0) { throw 'psql returned a nonzero exit code.' }
    $line = ($dbResponse | Select-Object -Last 1).Trim()
    $part = $line.Split('|')
    if ($part.Length -ne 5 -or $part[0] -ne $reviewDatabase -or [int]$part[1] -ne 1 -or [int]$part[2] -lt 100 -or [int]$part[3] -le 0 -or [int]$part[4] -le 0) {
        throw "Unexpected non-secret database summary: $line"
    }
    Record-Result 'Installed review database' 'PASS' ("$($part[0]): citext present; tables=$($part[2]); products=$($part[3]); migrations=$($part[4])")
} catch {
    Record-Result 'Installed review database' 'FAIL' $_.Exception.Message
}

Write-Host "`n=== PROJECT AUDITS ===" -ForegroundColor Cyan
if (-not $SkipTests) {
    if (Get-Command npm.cmd -ErrorAction SilentlyContinue) {
        Invoke-NativeCheck 'Evidence audit (strict)' { & npm.cmd run audit:strict }
        Invoke-NativeCheck 'Manual/final evidence audit' { & npm.cmd run audit:final }
        if (Test-Path (Join-Path $project 'scripts/audit-submission.cjs')) {
            Invoke-NativeCheck 'Submission structure audit' { & npm.cmd run audit:submission }
        } else {
            Record-Result 'Submission structure audit' 'FAIL' 'scripts/audit-submission.cjs missing; reviewed patch may not be applied.'
        }
        if (Test-Path (Join-Path $project 'node_modules/.bin/tsc.cmd')) {
            Invoke-NativeCheck 'TypeScript static check' { & (Join-Path $project 'node_modules/.bin/tsc.cmd') --noEmit }
        } else {
            Record-Result 'TypeScript static check' 'FAIL' 'node_modules missing: run npm ci first.'
        }
        if ($originalWebOk) {
            # e2e/*.spec.ts currently hardcode localhost:8081; this is intentional.
            Invoke-NativeCheck 'Playwright UI tests on 8081 (Chromium + Firefox)' { & npm.cmd run test:ui }
        } else {
            Record-Result 'Playwright UI tests on 8081 (Chromium + Firefox)' 'FAIL' '8081 unavailable; suite not run.'
        }
        if ($RunApi) {
            if ($env:GITHUB_TOKEN -and $env:GITHUB_OWNER -and $env:GITHUB_REPO) {
                Invoke-NativeCheck 'Authorized GitHub API suite' { & npm.cmd run test:api }
            } else {
                Record-Result 'Authorized GitHub API suite' 'SKIP' 'Set GITHUB_OWNER, GITHUB_REPO, GITHUB_TOKEN for a disposable authorized test repo, then rerun -RunApi.'
            }
        } else {
            Record-Result 'Authorized GitHub API suite' 'SKIP' 'Not requested; API needs authorized private test repo and token. Historical result 10/10.'
        }
    } else {
        Record-Result 'Node/NPM test suite' 'FAIL' 'npm.cmd was not found in PATH.'
    }

    if (-not $SkipPhpUnit) {
        $phpDir = Join-Path $env:USERPROFILE 'Desktop/web-programming/sqa-unit-tests'
        $phpunit = Join-Path $phpDir 'vendor/phpunit/phpunit/phpunit'
        if ((Get-Command php -ErrorAction SilentlyContinue) -and (Test-Path $phpunit)) {
            Push-Location $phpDir
            try {
                Invoke-NativeCheck 'PHPUnit on original web-programming project' { & php $phpunit tests/UserServiceTest.php }
            } finally { Pop-Location }
        } else {
            Record-Result 'PHPUnit on original web-programming project' 'SKIP' 'PHP or original-project PHPUnit is unavailable locally.'
        }
    } else {
        Record-Result 'PHPUnit on original web-programming project' 'SKIP' 'Explicit -SkipPhpUnit option.'
    }
} else {
    Record-Result 'Automated test reruns' 'SKIP' 'Explicit -SkipTests option; no current-run test results were claimed.'
}

Invoke-NativeCheck 'Git whitespace check' { & git diff --check }
Invoke-NativeCheck 'Staged Git whitespace check' { & git diff --cached --check }

Write-Host "`n=== LOCAL GIT STATUS ===" -ForegroundColor Cyan
& git status --short
Write-Host 'NOTE: Review .vscode, INSTALL.md, docs, screenshots and any other untracked files before staging.' -ForegroundColor Yellow
Write-Host 'NOTE: Do not use git add -A or git push until sensitive local files and screenshots have been reviewed.' -ForegroundColor Yellow

$now = Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'
$lines = New-Object 'System.Collections.Generic.List[string]'
$lines.Add('# IT 3006 - Local audit execution (28 November 2026)')
$lines.Add('')
$lines.Add("**Generated by PowerShell on the tester machine:** $now")
$lines.Add('')
$lines.Add('This is a script-generated report of the current local execution. `PASS` applies only to the named check. `SKIP` is not a pass. No raw credentials, tokens, or connection strings are recorded.')
$lines.Add('')
$lines.Add('| Check | Status | Outcome |')
$lines.Add('|---|---|---|')
foreach ($x in $script:results) {
    $safeDetail = ($x.Detail -replace '\|', '/' -replace '[\r\n]+', ' ')
    $safeName = $x.Name -replace '\|', '/'
    $lines.Add("| $safeName | $($x.Status) | $safeDetail |")
}
$lines.Add('')
$lines.Add('**Important scope:** Playwright UI tests target the original `8081` store; the new `8082` store is checked separately for HTTP and seeded DB content. Historical manual screenshots cannot be reinterpreted as screenshots from this run. All outputs printed in the console should be reviewed separately before public sharing.')
$lines.Add('')
$lines.Add('**Remaining acceptance items:** verify TC-MAN-07 homepage-state evidence; inspect screenshot privacy; independently retest first-time Compose init SQL on a new empty volume before claiming it is clean-room proven; confirm GitHub push and Moodle receipt.')
[System.IO.File]::WriteAllLines($reportPath, [string[]]$lines, ([System.Text.UTF8Encoding]::new($false)))
Write-Host "`nAUDIT REPORT WRITTEN: $reportPath" -ForegroundColor Green

$failed = @($script:results | Where-Object { $_.Status -eq 'FAIL' })
$passed = @($script:results | Where-Object { $_.Status -eq 'PASS' })
$skipped = @($script:results | Where-Object { $_.Status -eq 'SKIP' })
Write-Host ("CHECK SUMMARY: PASS={0} FAIL={1} SKIP={2}" -f $passed.Count,$failed.Count,$skipped.Count) -ForegroundColor Cyan
if ($failed.Count -gt 0) {
    Write-Warning 'Audit has failures. Fix these before claiming final submission readiness.'
} else {
    Write-Host 'No failed automated checks; inspect the SKIP items and manual evidence before pushing.' -ForegroundColor Green
}
