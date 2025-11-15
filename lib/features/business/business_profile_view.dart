import 'package:bim/widgets/whas_app_icon.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BusinessProfileView extends StatelessWidget {
  final Map<String, dynamic> business;
  final void Function()? onEdit;
  final bool showQr;
  final bool showContactActions;

  const BusinessProfileView({
    super.key,
    required this.business,
    this.onEdit,
    this.showQr = true,
    this.showContactActions = true,
  });

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri))
      await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final name = business['business_name'] ?? business['name'] ?? '';
    final profileImage = business['logo'] ?? '';
    final cover = business['cover'] ?? '';
    final phone = business['phone'] ?? '';
    final about = business['about'] ?? '';
    final category = business['category'] ?? '';
    final subcategory = business['subcategory'] ?? '';
    final profileCode = business['profilecod'] ?? '';

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // cover
          if (cover.isNotEmpty)
            CachedNetworkImage(
              imageUrl: cover,
              height: 180,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  Container(height: 180, color: Colors.grey.shade200),
            ),
          const SizedBox(height: 12),
          ListTile(
            leading: CircleAvatar(
              radius: 34,
              backgroundImage: profileImage.isNotEmpty
                  ? NetworkImage(profileImage)
                  : null,
              child: profileImage.isEmpty
                  ? Icon(Icons.storefront_outlined)
                  : null,
            ),
            title: Text(name, style: Theme.of(context).textTheme.titleLarge),
            subtitle: Text('$category • $subcategory'),
            trailing: IconButton(icon: Icon(Icons.edit), onPressed: onEdit),
          ),
          Padding(padding: const EdgeInsets.all(16.0), child: Text(about)),

          // contact actions
          if (showContactActions)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: phone.isNotEmpty
                        ? () => _launchUrl('tel:$phone')
                        : null,
                    icon: const Icon(Icons.call),
                    label: const Text('Call'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: phone.isNotEmpty
                        ? () => _launchUrl('https://wa.me/$phone')
                        : null,
                    icon: WhatsAppIcon(),
                    label: const Text('WhatsApp'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 16),

          // gallery (صور)
          if ((business['images'] ?? []).isNotEmpty)
            SizedBox(
              height: 120,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: (business['images'] as List).length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final url = (business['images'] as List)[i];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: url,
                      width: 160,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),

          const SizedBox(height: 20),

          // QR code and profile code
          if (showQr && profileCode != null)
            Center(
              child: Column(
                children: [
                  QrImageView(
                    data: 'https://businessinmap.com/profile/$profileCode',
                    size: 160,
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 8),
                  Text(profileCode.toString()),
                ],
              ),
            ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
