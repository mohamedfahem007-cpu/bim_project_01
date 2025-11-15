# ==========================================
# BIM Project Translation Manager (UTF-8 Safe)
# ==========================================

$basePath = "lib/core/localization/locales"
$templateFile = "$basePath/template.json"

# Supported languages
$languages = @("ar", "en", "tr", "fr", "de", "it", "ru", "es")

# Ensure localization folder exists
if (-not (Test-Path $basePath)) {
    Write-Host "Creating locales directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $basePath | Out-Null
}

# Create template.json if it doesn't exist
if (-not (Test-Path $templateFile)) {
    Write-Host "Creating template.json file..." -ForegroundColor Yellow
    @{} | ConvertTo-Json | Set-Content -Encoding UTF8 $templateFile
}

# Load the template
$template = @{}
if (Test-Path $templateFile) {
    $template = Get-Content $templateFile -Raw | ConvertFrom-Json
}

# Function to update or create translation file
function Update-TranslationFile($lang) {
    $filePath = "$basePath/$lang.json"
    $translations = @{}

    if (Test-Path $filePath) {
        $translations = Get-Content $filePath -Raw | ConvertFrom-Json
    }

    $addedCount = 0

    foreach ($key in $template.PSObject.Properties.Name) {
        if (-not $translations.ContainsKey($key)) {
            $translations[$key] = $template.$key
            $addedCount++
        }
    }

    $translations | ConvertTo-Json -Depth 10 | Set-Content -Encoding UTF8 $filePath
    Write-Host "[ $lang ] Updated ($addedCount new keys)" -ForegroundColor Green
}

# Process all languages
foreach ($lang in $languages) {
    Update-TranslationFile $lang
}

Write-Host "--------------------------------------"
Write-Host "All translation files updated successfully!"
Write-Host "--------------------------------------"