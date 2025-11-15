import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

typedef OnLocationPicked = Future<void> Function(double lat, double lng);

class BusinessLocationEditor extends StatefulWidget {
  final double? initialLat;
  final double? initialLng;
  final OnLocationPicked? onPicked;

  const BusinessLocationEditor({
    super.key,
    this.initialLat,
    this.initialLng,
    this.onPicked,
  });

  @override
  State<BusinessLocationEditor> createState() => _BusinessLocationEditorState();
}

class _BusinessLocationEditorState extends State<BusinessLocationEditor> {
  double? _lat;
  double? _lng;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _lat = widget.initialLat;
    _lng = widget.initialLng;
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _loading = true);
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar('error'.tr, 'enable_location_service'.tr);
      setState(() => _loading = false);
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar('error'.tr, 'location_permission_denied'.tr);
        setState(() => _loading = false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar('error'.tr, 'location_permission_denied_forever'.tr);
      setState(() => _loading = false);
      return;
    }

    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );
    setState(() {
      _lat = pos.latitude;
      _lng = pos.longitude;
      _loading = false;
    });

    if (widget.onPicked != null) await widget.onPicked!(_lat!, _lng!);
  }

  void _openMaps() {
    if (_lat == null || _lng == null) return;
    final uri = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$_lat,$_lng",
    );
    launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('location'.tr, style: Get.textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: _loading ? null : _getCurrentLocation,
              icon: const Icon(Icons.my_location),
              label: Text(_loading ? 'locating'.tr : 'use_current_location'.tr),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: _lat == null ? null : _openMaps,
              icon: const Icon(Icons.map),
              label: Text('open_map'.tr),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (_lat != null && _lng != null)
          Text(
            '${'latitude'.tr}: ${_lat!.toStringAsFixed(6)}, ${'longitude'.tr}: ${_lng!.toStringAsFixed(6)}',
          ),
      ],
    );
  }
}
