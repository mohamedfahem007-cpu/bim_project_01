import 'package:bim/modules/profile/views/profile_qr_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileQRButton extends StatefulWidget {
  final String userId;
  const ProfileQRButton({super.key, required this.userId});

  @override
  State<ProfileQRButton> createState() => _ProfileQRButtonState();
}

class _ProfileQRButtonState extends State<ProfileQRButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
      lowerBound: 0.85,
      upperBound: 1.0,
    );

    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        splashColor: Colors.blue.withOpacity(0.3),
        onTap: () {
          _controller.forward().then((_) {
            _controller.reverse();
            Get.to(() => ProfileQRView(userId: widget.userId));
          });
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.qr_code_2,
            size: 28,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
