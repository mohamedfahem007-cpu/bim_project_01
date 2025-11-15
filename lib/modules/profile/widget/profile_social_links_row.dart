import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileSocialLinksRow extends StatelessWidget {
  final String? facebook;
  final String? instagram;
  final String? tiktok;
  final String? website;

  const ProfileSocialLinksRow({
    super.key,
    this.facebook,
    this.instagram,
    this.tiktok,
    this.website,
  });

  Future<void> _open(String? url) async {
    if (url == null || url.isEmpty) return;

    final uri = Uri.parse(url.trim());

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _iconItem({
    required String asset,
    required String? link,
    required Color color,
  }) {
    if (link == null || link.isEmpty) {
      return const SizedBox.shrink();
    }

    return InkWell(
      onTap: () => _open(link),
      borderRadius: BorderRadius.circular(50),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Image.asset(asset, height: 26, width: 26, color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _iconItem(
          asset: "assets/icons/facebook.png",
          link: facebook,
          color: color,
        ),
        _iconItem(
          asset: "assets/icons/instagram.png",
          link: instagram,
          color: color,
        ),
        _iconItem(asset: "assets/icons/tiktok.png", link: tiktok, color: color),
        _iconItem(asset: "assets/icons/web.png", link: website, color: color),
      ],
    );
  }
}
