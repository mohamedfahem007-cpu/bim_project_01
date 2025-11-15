# clean_old_releases_windows.ps1
param(
    [string]$currentVersion = "0.0.1",
    [bool]$archiveOld = $true
)

$releasePath = "releases"
$archivePath = Join-Path $releasePath "archive"

if (!(Test-Path $releasePath)) {
    Write-Host "releases folder not found."
    exit 1
}

if ($archiveOld -and !(Test-Path $archivePath)) {
    New-Item -ItemType Directory -Force -Path $archivePath | Out-Null
    Write-Host "Archive folder created: $archivePath"
}

$oldReleases = Get-ChildItem -Path $releasePath -Filter "BIM_Project_v*.zip" -File |
    Where-Object { $_.Name -notmatch [regex]::Escape($currentVersion) }

if ($oldReleases.Count -eq 0) {
    Write-Host "No releases older than $currentVersion found."
    exit 0
}

Write-Host "`nFound $($oldReleases.Count) old release(s):"
$oldReleases | ForEach-Object { Write-Host " - $($_.Name)" }

$confirm = Read-Host "`nMove these files to archive? (Y/N)"
if ($confirm -match "^[Yy]$") {
    foreach ($file in $oldReleases) {
        if ($archiveOld) {
            Move-Item $file.FullName -Destination $archivePath -Force
            Write-Host "Moved: $($file.Name)"
        } else {
            Remove-Item $file.FullName -Force
            Write-Host "Deleted: $($file.Name)"
        }
    }
    Write-Host "`nOld releases cleaned."
} else {
    Write-Host "Operation cancelled."
}