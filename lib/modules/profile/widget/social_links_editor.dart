import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialLinksRow extends StatelessWidget {
  final String? facebook;
  final String? instagram;
  final String? tiktok;
  final String? website;

  const SocialLinksRow({
    super.key,
    this.facebook,
    this.instagram,
    this.tiktok,
    this.website,
  });

  Future<void> _open(String? url) async {
    if (url != null && await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    Widget icon(String asset, String? link) {
      if (link == null || link.isEmpty) return const SizedBox();

      return GestureDetector(
        onTap: () => _open(link),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(asset, width: 26, height: 26, color: primary),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        icon("assets/icons/facebook.png", facebook),
        icon("assets/icons/instagram.png", instagram),
        icon("assets/icons/tiktok.png", tiktok),
        icon("assets/icons/web.png", website),
      ],
    );
  }
}
