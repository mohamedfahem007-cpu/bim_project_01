import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

class AppImagePickerCropper {
  static final ImagePicker _picker = ImagePicker();

  /// Pick + Crop
  static Future<File?> pickAndCrop({
    required BuildContext context,
    required CropAspectRatio aspectRatio,
    int compressQuality = 85,
  }) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return null;

      final cropped = await ImageCropper().cropImage(
        sourcePath: image.path,
        compressQuality: compressQuality,
        aspectRatio: aspectRatio,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Edit Image',
            toolbarColor: Colors.black,
            toolbarWidgetColor: Colors.white,
            hideBottomControls: false,
            lockAspectRatio: false,
          ),
          IOSUiSettings(title: 'Edit Image'),
        ],
      );

      return cropped != null ? File(cropped.path) : null;
    } catch (e) {
      return null;
    }
  }
}
