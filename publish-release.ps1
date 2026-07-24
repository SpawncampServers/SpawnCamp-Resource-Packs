$ErrorActionPreference = "Stop"

$tag = "resource-packs-2026-07"
$title = "John Smith Legacy Java 26.2 v4 + Bedrock 26.30"
$javaPack = Join-Path $PSScriptRoot "release-assets/John Smith Legacy 26.2 v4.zip"
$bedrockPack = Join-Path $PSScriptRoot "release-assets/John Smith Legacy Bedrock 26.30.mcpack"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) is not installed. Install it, then run 'gh auth login'."
}

if (-not (Test-Path $javaPack) -or -not (Test-Path $bedrockPack)) {
    throw "One or both files are missing from the release-assets folder."
}

& gh auth status | Out-Host
if ($LASTEXITCODE -ne 0) {
    throw "GitHub CLI is not authenticated. Run 'gh auth login' first."
}

$notes = @"
Unmodified John Smith Legacy resource packs for SpawnCampServers multiplayer use.

Credit: JimStoneCraft and JohnSmith
Official source: https://www.johnsmithlegacy.co.uk/

Java: John Smith Legacy 26.2 v4
Bedrock: John Smith Legacy Bedrock 26.30
"@

& gh release create $tag $javaPack $bedrockPack --title $title --notes $notes
if ($LASTEXITCODE -ne 0) {
    throw "GitHub Release creation failed."
}

Write-Host "Release created successfully." -ForegroundColor Green
