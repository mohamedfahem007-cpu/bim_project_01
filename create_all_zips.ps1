# create_all_zips.ps1
# Version: 1.4.0
# This script compresses all main folders inside /lib into separate ZIP files

$version = "1.4.0"
$libFolders = @("core", "data", "pages", "widgets", "controllers", "services")

foreach ($folder in $libFolders) {
    $targetDir = "lib/$folder"
    $zipName = "releases\BIM_${folder}_v$version.zip"

    if (Test-Path $targetDir) {
        if (Test-Path $zipName) {
            Remove-Item $zipName -Force
        }

        Compress-Archive -Path $targetDir -DestinationPath $zipName -Force
        Write-Host "Compressed folder: $folder --> $zipName"
    }
    else {
        Write-Host "Skipped $folder (folder not found)"
    }
}

Write-Host "All available lib folders have been zipped successfully."