import 'package:bim/widgets/interactive/app_glass_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppDialogs {
  /// ✅ نجاح
  static void showSuccess(
    String message, {
    String? title,
    VoidCallback? onConfirm,
  }) {
    Get.dialog(
      AppGlassDialog.success(
        message,
        title: title ?? 'تم بنجاح'.tr,
        onConfirm: onConfirm,
      ),
      barrierDismissible: true,
    );
  }

  /// ❌ خطأ
  static void showError(
    String message, {
    String? title,
    VoidCallback? onConfirm,
  }) {
    Get.dialog(
      AppGlassDialog.error(
        message,
        title: title ?? 'خطأ'.tr,
        onConfirm: onConfirm,
      ),
      barrierDismissible: true,
    );
  }

  /// ⚠️ تحذير
  static void showWarning(
    String message, {
    String? title,
    VoidCallback? onConfirm,
  }) {
    Get.dialog(
      AppGlassDialog.warning(
        message,
        title: title ?? 'تحذير'.tr,
        onConfirm: onConfirm,
      ),
      barrierDismissible: true,
    );
  }

  /// 🧩 مخصص
  static void showCustom({
    String? title,
    required Widget content,
    String? confirmText,
    VoidCallback? onConfirm,
    bool dismissible = true,
  }) {
    Get.dialog(
      AppGlassDialog(
        title: title,
        content: content,
        confirmText: confirmText ?? 'موافق'.tr,
        onConfirm: onConfirm,
      ),
      barrierDismissible: dismissible,
    );
  }
}
