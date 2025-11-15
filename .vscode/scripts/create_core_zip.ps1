# create_core_zip.ps1
param(
    [string]$folderName = "core",
    [string]$version = "0.0.1"
)

$libPath = "lib\$folderName"
$releasePath = "releases"
$zipName = "BIM_${folderName}_v$version.zip"
$zipFile = Join-Path $releasePath $zipName

if (!(Test-Path $releasePath)) {
    New-Item -ItemType Directory -Force -Path $releasePath | Out-Null
}

if (Test-Path $libPath) {
    if (Test-Path $zipFile) { Remove-Item $zipFile -Force }
    Compress-Archive -Path "$libPath\*" -DestinationPath $zipFile -Force
    Write-Host "Created: $zipFile"
} else {
    Write-Host "Folder not found: $libPath"
}