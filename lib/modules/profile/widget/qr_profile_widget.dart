import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:get/get.dart';
import 'dart:io';

class QRProfileWidget extends StatefulWidget {
  final String profileCode; // النص أو الرابط الذي سيشفّر في QR
  final String title;

  const QRProfileWidget({
    super.key,
    required this.profileCode,
    required this.title,
  });

  @override
  State<QRProfileWidget> createState() => _QRProfileWidgetState();
}

class _QRProfileWidgetState extends State<QRProfileWidget> {
  final GlobalKey _globalKey = GlobalKey();
  bool _saving = false;

  Future<void> _saveAndShare() async {
    try {
      setState(() => _saving = true);
      RenderRepaintBoundary boundary =
          _globalKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3);
      ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      final bytes = byteData!.buffer.asUint8List();

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/${widget.title}_qr.png');
      await file.writeAsBytes(bytes);

      await Share.shareXFiles([XFile(file.path)], text: widget.title);
    } catch (e) {
      Get.snackbar('error'.tr, 'save_failed'.tr);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RepaintBoundary(
          key: _globalKey,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(widget.title, style: Get.textTheme.titleMedium),
                const SizedBox(height: 8),
                QrImage(
                  data: widget.profileCode,
                  version: QrVersions.auto,
                  size: 180,
                ),
                const SizedBox(height: 8),
                Text(widget.profileCode, style: Get.textTheme.bodySmall),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: _saving ? null : _saveAndShare,
          icon: const Icon(Icons.download),
          label: Text(_saving ? 'saving'.tr : 'download_qr'.tr),
        ),
      ],
    );
  }
}
