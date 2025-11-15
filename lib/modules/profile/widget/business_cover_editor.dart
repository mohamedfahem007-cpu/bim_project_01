import 'dart:io';
import 'package:bim/core/widgets/image_cropper_wrapper.dart';
import 'package:bim/widgets/app_loader_overlay.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

typedef OnImagePicked = Future<void> Function(File file);

class BusinessCoverEditor extends StatefulWidget {
  final String? initialCoverUrl;
  final OnImagePicked? onImagePicked;

  const BusinessCoverEditor({
    super.key,
    this.initialCoverUrl,
    this.onImagePicked,
  });

  @override
  State<BusinessCoverEditor> createState() => _BusinessCoverEditorState();
}

class _BusinessCoverEditorState extends State<BusinessCoverEditor> {
  bool _loading = false;
  File? _localFile;

  Future<void> _pickImage() async {
    final picked = await AppImagePickerCropper.pickAndCrop(context: context);
    if (picked == null) return;

    setState(() {
      _localFile = picked;
    });

    if (widget.onImagePicked != null) {
      setState(() {
        _loading = true;
      });
      await widget.onImagePicked!(picked);
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final coverWidget = _localFile != null
        ? Image.file(_localFile!, fit: BoxFit.cover, width: double.infinity)
        : (widget.initialCoverUrl != null && widget.initialCoverUrl!.isNotEmpty)
        ? Image.network(
            widget.initialCoverUrl!,
            fit: BoxFit.cover,
            width: double.infinity,
          )
        : Container(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
          );

    return AppLoaderOverlay(
      child: Stack(
        children: [
          SizedBox(height: 180, width: double.infinity, child: coverWidget),
          Positioned(
            right: 12,
            top: 12,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              onPressed: _pickImage,
              icon: const Icon(Icons.camera_alt_outlined),
              label: Text('change_cover'.tr),
            ),
          ),
        ],
      ),
    );
  }
}
