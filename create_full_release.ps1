# ==============================
# أداة إنشاء إصدار مشروع BIM - الإصدار 3.6
# بدون صوت - إشعار مرئي فقط
# ==============================

Add-Type -AssemblyName PresentationFramework

# --- إعداد الملفات ---
$versionFile = "version.txt"
$changelogFile = "changelog.txt"

if (!(Test-Path $versionFile)) {
    "1.0.0" | Out-File $versionFile
    Write-Host "تم إنشاء ملف الإصدار الأولي: 1.0.0"
}

$currentVersion = Get-Content $versionFile
Write-Host ""
Write-Host "الإصدار الحالي: $currentVersion"
$choice = Read-Host "هل ترغب في زيادة رقم الإصدار تلقائيًا؟ (y/n)"

if ($choice -eq "y" -or $choice -eq "Y") {
    $split = $currentVersion.Split('.')
    $major = [int]$split[0]
    $minor = [int]$split[1]
    $patch = [int]$split[2] + 1
    $newVersion = "$major.$minor.$patch"
    $mode = "تلقائي"
} else {
    $newVersion = Read-Host "أدخل رقم الإصدار الجديد يدويًا (مثل 1.4.2)"
    $mode = "يدوي"
}

$newVersion | Out-File $versionFile -Force
Write-Host ""
Write-Host "وضع التحديث: $mode"
Write-Host "الإصدار الجديد: $newVersion"

# --- إعداد المجلدات ---
$releaseFolder = "BIM_Project_v$newVersion"
$releaseZip    = "$releaseFolder.zip"
$notesFile     = "$releaseFolder\release_notes.txt"

# --- الملفات المطلوب تضمينها ---
$zipParts = @(
    "releases\BIM_core_v$newVersion.zip",
    "releases\BIM_data_v$newVersion.zip",
    "releases\BIM_pages_v$newVersion.zip",
    "releases\BIM_widgets_v$newVersion.zip",
    "releases\BIM_controllers_v$newVersion.zip",
    "releases\BIM_services_v$newVersion.zip"
)

# --- حذف الإصدار السابق إن وجد ---
if (Test-Path $releaseFolder) {
    Remove-Item -Recurse -Force $releaseFolder
}
New-Item -ItemType Directory -Path $releaseFolder | Out-Null

# --- نسخ الملفات ---
$addedFiles = @()
foreach ($zip in $zipParts) {
    if (Test-Path $zip) {
        Copy-Item $zip -Destination $releaseFolder
        Write-Host "تمت إضافة الملف: $zip"
        $addedFiles += $zip
    } else {
        Write-Host "تم تخطي الملف (غير موجود): $zip"
    }
}

# --- إنشاء ملاحظات الإصدار ---
$date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
"====================================="        | Out-File $notesFile
"        ملاحظات إصدار مشروع BIM         "   | Out-File $notesFile -Append
"====================================="        | Out-File $notesFile -Append
"الإصدار: $newVersion"                         | Out-File $notesFile -Append
"الوضع: $mode"                                 | Out-File $notesFile -Append
"تاريخ الإنشاء: $date"                        | Out-File $notesFile -Append
""                                             | Out-File $notesFile -Append
"الملفات المضافة:"                            | Out-File $notesFile -Append
foreach ($file in $addedFiles) {
    "- $file" | Out-File $notesFile -Append
}
""                                             | Out-File $notesFile -Append
"نهاية الملاحظات"                             | Out-File $notesFile -Append

# --- ضغط الإصدار ---
if (Test-Path $releaseZip) {
    Remove-Item $releaseZip -Force
}
Compress-Archive -Path $releaseFolder -DestinationPath $releaseZip -Force

# --- تحديث سجل changelog ---
$logEntry = @"
=====================================
الإصدار: $newVersion
الوضع: $mode
تاريخ الإنشاء: $date
الملفات المضمنة:
$($addedFiles -join "`n")
=====================================
"@
Add-Content -Path $changelogFile -Value $logEntry
Write-Host "تم تحديث سجل الإصدارات بنجاح."

# --- إشعار مرئي بسيط ---
(New-Object -ComObject WScript.Shell).Popup("تم إنشاء الإصدار بنجاح: $newVersion", 5, "BIM Project", 64)

# --- ملخص العملية ---
Write-Host "======================================="
Write-Host "✅ تم إنشاء الإصدار بنجاح!"
Write-Host "📦 اسم الملف: $releaseZip"
Write-Host "🔢 رقم الإصدار: $newVersion"
Write-Host "🗒️ ملف الملاحظات: $notesFile"
Write-Host "📘 سجل الإصدارات: $changelogFile"
Write-Host "🕓 تاريخ الإنشاء: $date"
Write-Host "======================================="