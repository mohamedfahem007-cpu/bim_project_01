# create_all_zips.ps1
param(
    [string]$version = "0.0.1"
)

$libFolders = Get-ChildItem -Path "lib" -Directory
$releasePath = "releases"

if (!(Test-Path $releasePath)) {
    New-Item -ItemType Directory -Force -Path $releasePath | Out-Null
}

foreach ($folder in $libFolders) {
    $zipFile = Join-Path $releasePath "BIM_${($folder.Name)}_v$version.zip"
    if (Test-Path $zipFile) { Remove-Item $zipFile -Force }
    Compress-Archive -Path "$($folder.FullName)\*" -DestinationPath $zipFile -Force
    Write-Host "Zipped: $($folder.Name) -> $zipFile"
}

Write-Host "All lib folders zipped successfully."