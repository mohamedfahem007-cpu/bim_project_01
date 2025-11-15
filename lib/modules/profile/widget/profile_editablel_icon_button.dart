import 'package:flutter/material.dart';

class ProfileEditableIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const ProfileEditableIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Positioned(
      right: 10,
      bottom: 10,
      child: GestureDetector(
        onTap: onTap,
        child: CircleAvatar(
          radius: 18,
          backgroundColor: color,
          child: Icon(icon, size: 18, color: Colors.white),
        ),
      ),
    );
  }
}
