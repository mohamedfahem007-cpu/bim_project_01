import 'dart:io';

import 'package:bim/core/widgets/app_image_picker_cropper.dart';
import 'package:bim/widgets/app_loader_overlay.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

typedef OnLogoPicked = Future<void> Function(File file);

class BusinessLogoEditor extends StatefulWidget {
  final String? initialLogoUrl;
  final OnLogoPicked? onLogoPicked;

  const BusinessLogoEditor({super.key, this.initialLogoUrl, this.onLogoPicked});

  @override
  State<BusinessLogoEditor> createState() => _BusinessLogoEditorState();
}

class _BusinessLogoEditorState extends State<BusinessLogoEditor> {
  bool _loading = false;
  File? _localFile;

  Future<void> _pickLogo() async {
    final picked = await AppImagePickerCropper.pickAndCrop(context);
    if (picked == null) return;

    setState(() {
      _localFile = picked;
    });
    if (widget.onLogoPicked != null) {
      setState(() {
        _loading = true;
      });
      await widget.onLogoPicked!(picked);
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _localFile != null
        ? CircleAvatar(radius: 48, backgroundImage: FileImage(_localFile!))
        : (widget.initialLogoUrl != null && widget.initialLogoUrl!.isNotEmpty)
        ? CircleAvatar(
            radius: 48,
            backgroundImage: NetworkImage(widget.initialLogoUrl!),
          )
        : CircleAvatar(
            radius: 48,
            child: Icon(Icons.storefront_outlined, size: 36),
          );

    return AppLoaderOverlay(
      child: Column(
        children: [
          GestureDetector(
            onTap: _pickLogo,
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                avatar,
                Container(
                  margin: const EdgeInsets.only(right: 6, bottom: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(6),
                  child: const Icon(Icons.edit, size: 18, color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: _pickLogo, child: Text('change_logo'.tr)),
        ],
      ),
    );
  }
}
