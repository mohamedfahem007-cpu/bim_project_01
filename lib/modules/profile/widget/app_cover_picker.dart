import 'dart:io';
import 'package:bim/core/widgets/app_image_picker_cropper.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';

class AppCoverPicker extends StatefulWidget {
  final String? imageUrl;
  final Function(File file) onPicked;

  const AppCoverPicker({super.key, this.imageUrl, required this.onPicked});

  @override
  State<AppCoverPicker> createState() => _AppCoverPickerState();
}

class _AppCoverPickerState extends State<AppCoverPicker> {
  File? _local;

  Future<void> _pick() async {
    final picked = await AppImagePickerCropper.pickAndCrop(
      context: context,
      aspectRatio: const CropAspectRatio(ratioX: 16, ratioY: 9),
    );

    if (picked != null) {
      setState(() => _local = picked);
      widget.onPicked(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pick,
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.grey.shade300,
          image: _local != null
              ? DecorationImage(image: FileImage(_local!), fit: BoxFit.cover)
              : (widget.imageUrl != null
                    ? DecorationImage(
                        image: NetworkImage(widget.imageUrl!),
                        fit: BoxFit.cover,
                      )
                    : null),
        ),
        child: (_local == null && widget.imageUrl == null)
            ? const Center(child: Icon(Icons.add_photo_alternate, size: 36))
            : null,
      ),
    );
  }
}
