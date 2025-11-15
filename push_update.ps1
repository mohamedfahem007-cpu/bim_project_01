<#
.SYNOPSIS
رفع آخر تحديثات مشروع BIM إلى GitHub تلقائيًا
#>

# 🔹 إعدادات أساسية
$repoPath = "C:\bim"   # ← غيّر هذا إلى مسار مجلد مشروعك
$branch = "main"       # ← غيّر إلى master إذا كان مستودعك يستخدم هذا الاسم

# 🔹 انتقل إلى مجلد المشروع
Set-Location $repoPath

# 🔹 عرض حالة المشروع
Write-Host "📂 الانتقال إلى مجلد المشروع: $repoPath"
Write-Host "🔍 التحقق من حالة الملفات..."
git status

# 🔹 تأكيد المتابعة
$confirm = Read-Host "هل تريد متابعة رفع التحديثات إلى GitHub؟ (y/n)"
if ($confirm -ne 'y') {
    Write-Host "❌ تم الإلغاء من قبل المستخدم."
    exit
}

# 🔹 إدخال رسالة التحديث (Commit message)
$commitMessage = Read-Host "أدخل وصف التحديث (مثلاً: تحديث الإصدار 1.4 - تحسين الواجهة)"

# 🔹 تنفيذ أوامر Git
Write-Host "`n🔧 إضافة جميع الملفات المعدّلة..."
git add .

Write-Host "📝 إنشاء نقطة حفظ (Commit)..."
git commit -m $commitMessage

Write-Host "🚀 رفع التعديلات إلى الفرع '$branch' ..."
git push origin $branch

# 🔹 إنشاء إصدار رسمي (اختياري)
$createTag = Read-Host "هل ترغب بإنشاء إصدار جديد (Tag)؟ (y/n)"
if ($createTag -eq 'y') {
    $version = Read-Host "أدخل رقم الإصدار (مثلاً: v1.4.0)"
    git tag -a $version -m "إصدار جديد: $version"
    git push origin $version
    Write-Host "✅ تم إنشاء الإصدار $version بنجاح."
}

Write-Host "`n🎉 تم رفع التحديثات إلى GitHub بنجاح!"