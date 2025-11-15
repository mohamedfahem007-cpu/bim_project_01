import 'dart:io';
import 'package:bim/core/widgets/app_image_picker_cropper.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';

class AppLogoPicker extends StatefulWidget {
  final String? imageUrl;
  final Function(File file) onPicked;

  const AppLogoPicker({super.key, this.imageUrl, required this.onPicked});

  @override
  State<AppLogoPicker> createState() => _AppLogoPickerState();
}

class _AppLogoPickerState extends State<AppLogoPicker> {
  File? _local;

  Future<void> _pick() async {
    final file = await AppImagePickerCropper.pickAndCrop(
      context: context,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
    );

    if (file != null) {
      setState(() => _local = file);
      widget.onPicked(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pick,
      child: CircleAvatar(
        radius: 48,
        backgroundColor: Theme.of(
          context,
        ).colorScheme.primary.withOpacity(0.15),
        backgroundImage: _local != null
            ? FileImage(_local!)
            : (widget.imageUrl != null ? NetworkImage(widget.imageUrl!) : null)
                  as ImageProvider?,
        child: (_local == null && widget.imageUrl == null)
            ? Icon(
                Icons.camera_alt,
                size: 30,
                color: Theme.of(context).colorScheme.primary,
              )
            : null,
      ),
    );
  }
}
