import 'package:flutter/material.dart';
import '../../../core/widgets/app_avatar.dart';

class AppBusinessHeader extends StatelessWidget {
  final String? coverUrl;
  final String? logoUrl;
  final String businessName;
  final VoidCallback? onEditCover;
  final VoidCallback? onEditLogo;

  const AppBusinessHeader({
    super.key,
    required this.businessName,
    this.coverUrl,
    this.logoUrl,
    this.onEditCover,
    this.onEditLogo,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      children: [
        // Cover
        GestureDetector(
          onTap: onEditCover,
          child: Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              image: coverUrl != null
                  ? DecorationImage(
                      image: NetworkImage(coverUrl!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: coverUrl == null
                ? Icon(Icons.photo, size: 60, color: scheme.primary)
                : null,
          ),
        ),

        // Logo
        Positioned(
          bottom: -40,
          left: 16,
          child: GestureDetector(
            onTap: onEditLogo,
            child: AppAvatar(imageUrl: logoUrl, size: 80, isBusiness: true),
          ),
        ),

        // Business Name
        Positioned(
          bottom: -40,
          left: 115,
          child: Text(
            businessName,
            style: TextStyle(
              fontSize: 22,
              color: scheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
