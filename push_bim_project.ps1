param(
  [string]$projectName = "bim_project",
  [string]$version = "1.4.0"
)

function Write-UTF8File($path, $content) {
  $dir = Split-Path $path
  if (!(Test-Path $dir)) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
  }
  $content | Out-File -FilePath $path -Encoding utf8 -Force
}

# 1) Create project root
$root = Join-Path (Get-Location) $projectName
if (!(Test-Path $root)) {
  New-Item -ItemType Directory -Path $root | Out-Null
}

# 2) Create assets/lang and copy JSON translations
New-Item -ItemType Directory -Force -Path "$root/assets/lang" | Out-Null
Copy-Item -Path "./translations/*.json" -Destination "$root/assets/lang" -Force

Write-Host "Translation JSON files added."

# 3) Create pubspec.yaml
$pub = @"
name: $projectName
description: BIM Project
version: $version+1

environment:
  sdk: ">=2.18.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  dio: ^5.0.0
  get: ^4.6.5
  get_storage: ^2.0.3

flutter:
  assets:
    - assets/lang/
"@

Write-UTF8File "$root/pubspec.yaml" $pub

Write-Host "Project created successfully."