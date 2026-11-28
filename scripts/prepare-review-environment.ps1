# Generates a local, ignored Compose env file without exposing the database password.
# Run from any PowerShell directory. Does not start, stop, or remove containers.
param(
    [string]$SourcePath = "$env:USERPROFILE\Desktop\nopCommerce-4.90.8\nopCommerce-release-4.90.8"
)
$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$deployment = Join-Path $project 'deployment'
$compose = Join-Path $deployment 'compose.review.yml'
$envFile = Join-Path $deployment '.env'

if (-not (Test-Path -LiteralPath (Join-Path $SourcePath 'Dockerfile') -PathType Leaf)) {
    throw "Dockerfile not found in selected upstream release: $SourcePath"
}
if (-not (Test-Path -LiteralPath (Join-Path $SourcePath 'src') -PathType Container)) {
    throw "nopCommerce src directory not found in selected upstream release: $SourcePath"
}
if (-not (Test-Path -LiteralPath $compose -PathType Leaf)) {
    throw "Compose template not found: $compose"
}

if (Test-Path -LiteralPath $envFile) {
    Write-Host 'Existing deployment/.env preserved (never overwritten).' -ForegroundColor Yellow
} else {
    [byte[]]$randomBytes = New-Object byte[] 32
    $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    try { $rng.GetBytes($randomBytes) } finally { $rng.Dispose() }
    $password = [Convert]::ToBase64String($randomBytes)
    $normalizedPath = ([System.IO.Path]::GetFullPath($SourcePath)).Replace('\', '/')
    $rows = @(
        "NOPCOMMERCE_SOURCE_DIR=$normalizedPath",
        'POSTGRES_DB=nopcommerce_sqa_review',
        'POSTGRES_USER=nopcommerce_sqa_review',
        "POSTGRES_PASSWORD=$password"
    )
    [System.IO.File]::WriteAllLines($envFile, [string[]]$rows, ([System.Text.UTF8Encoding]::new($false)))
    Remove-Variable password, randomBytes -ErrorAction SilentlyContinue
    Write-Host 'Created deployment/.env (ignored; contains a locally generated DB password).' -ForegroundColor Green
}
& docker compose --env-file $envFile -f $compose config --quiet
if ($LASTEXITCODE -ne 0) { throw 'Docker Compose configuration validation failed.' }
Write-Host 'COMPOSE CONFIG VALIDATED. No containers changed.' -ForegroundColor Green
Write-Host 'Next optional step, only if asked: docker compose --env-file .\deployment\.env -f .\deployment\compose.review.yml up -d --build'
