# create_full_release.ps1
param(
    [string]$version = "",
    [switch]$gitCommit
)

$versionFile = "version.txt"
$changelogFile = "changelog.txt"
$releasePath = "releases"

# ensure releases folder exists
if (!(Test-Path $releasePath)) {
    New-Item -ItemType Directory -Force -Path $releasePath | Out-Null
}

# ensure version.txt exists and default to 0.0.1
if (!(Test-Path $versionFile)) {
    "0.0.1" | Out-File $versionFile
    Write-Host "Created version.txt with 0.0.1"
}

if ([string]::IsNullOrWhiteSpace($version)) {
    # read current version and increment patch
    $currentVersion = Get-Content $versionFile
    $split = $currentVersion.Split('.')
    if ($split.Count -ne 3) {
        Write-Host "Invalid version in version.txt. Resetting to 0.0.1"
        $currentVersion = "0.0.1"
        $split = $currentVersion.Split('.')
    }
    $major = [int]$split[0]
    $minor = [int]$split[1]
    $patch = [int]$split[2] + 1
    $newVersion = "$major.$minor.$patch"
} else {
    $newVersion = $version
}

# save new version
$newVersion | Out-File $versionFile -Force
Write-Host "New version: $newVersion"

# find zip parts for this version
$zipFiles = Get-ChildItem -Path $releasePath -Filter "BIM_*_v$newVersion.zip" -File

if ($zipFiles.Count -eq 0) {
    Write-Host "No part ZIP files found for version $newVersion in $releasePath."
    Write-Host "Run create_all_zips.ps1 first to generate parts, or create individual part zips."
    exit 1
}

# prepare release folder
$releaseFolder = "BIM_Project_v$newVersion"
$releaseFolderPath = Join-Path $releasePath $releaseFolder
if (Test-Path $releaseFolderPath) { Remove-Item -Recurse -Force $releaseFolderPath }
New-Item -ItemType Directory -Path $releaseFolderPath | Out-Null

# copy part zips into release folder
foreach ($zf in $zipFiles) {
    Copy-Item $zf.FullName -Destination $releaseFolderPath
}

# create release notes
$notesFile = Join-Path $releaseFolderPath "release_notes.txt"
$date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
"Release notes for BIM Project v$newVersion" | Out-File $notesFile
"Created: $date" | Out-File $notesFile -Append
"" | Out-File $notesFile -Append
"Included files:" | Out-File $notesFile -Append
foreach ($zf in $zipFiles) {
    "- $($zf.Name)" | Out-File $notesFile -Append
}

# create final full zip
$finalZip = Join-Path $releasePath "BIM_Project_v$newVersion.zip"
if (Test-Path $finalZip) { Remove-Item $finalZip -Force }
Compress-Archive -Path "$releaseFolderPath\*" -DestinationPath $finalZip -Force

Write-Host "Full release created: $finalZip"

# update changelog
$logEntry = @"
=====================================
Version: $newVersion
Created: $date
Parts:
$($zipFiles.Name -join "`n")
=====================================
"@
Add-Content -Path $changelogFile -Value $logEntry
Write-Host "changelog.txt updated."

# optional git commit
if ($gitCommit) {
    if (Get-Command git -ErrorAction SilentlyContinue) {
        git add .
        git commit -m "Release v$newVersion"
        Write-Host "Committed release v$newVersion to Git."
    } else {
        Write-Host "Git not found in PATH. Skipping git commit."
    }
}

Write-Host "Done."