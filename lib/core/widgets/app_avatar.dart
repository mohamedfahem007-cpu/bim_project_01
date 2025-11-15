import 'package:flutter/material.dart';

class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final VoidCallback? onTap;
  final bool isBusiness;

  const AppAvatar({
    super.key,
    this.imageUrl,
    this.size = 64,
    this.onTap,
    this.isBusiness = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: scheme.primary.withOpacity(0.15),
        child: ClipOval(
          child: Image.network(
            imageUrl ?? "",
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Icon(
              isBusiness ? Icons.store_rounded : Icons.person_rounded,
              size: size * 0.55,
              color: scheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
