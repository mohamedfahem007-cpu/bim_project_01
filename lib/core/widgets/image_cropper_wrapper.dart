import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

class AppImagePickerCropper {
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickAndCrop({
    required BuildContext context,
    CropAspectRatio? aspectRatio,
    int compressQuality = 85,
    int imageQuality = 80,
  }) async {
    /// PICK IMAGE
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: imageQuality,
    );

    if (image == null) return null;

    /// CROP IMAGE (new image_cropper API)
    final CroppedFile? cropped = await ImageCropper().cropImage(
      sourcePath: image.path,
      compressQuality: compressQuality,
      aspectRatio: aspectRatio,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: "Edit Image",
          toolbarColor: Colors.black87,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: "Edit Image"),
      ],
    );

    return cropped != null ? File(cropped.path) : null;
  }
}
