import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileActions extends StatelessWidget {
  final VoidCallback onCall;
  final VoidCallback onWhatsapp;
  final VoidCallback onFollow;

  final bool isFollowing;

  const ProfileActions({
    super.key,
    required this.onCall,
    required this.onWhatsapp,
    required this.onFollow,
    required this.isFollowing,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          /// ============================
          ///     📞 CALL BUTTON
          /// ============================
          _actionItem(
            icon: Icons.phone,
            label: "call".tr,
            color: primary,
            onTap: onCall,
          ),

          /// ============================
          ///     💬 WHATSAPP BUTTON
          /// ============================
          _actionItem(
            icon: Icons.whatsapp,
            label: "whatsapp".tr,
            color: Colors.green,
            onTap: onWhatsapp,
          ),

          /// ============================
          ///     ⭐ FOLLOW BUTTON
          /// ============================
          _actionItem(
            icon: isFollowing ? Icons.check : Icons.person_add,
            label: isFollowing ? "following".tr : "follow".tr,
            color: isFollowing ? Colors.blueGrey : primary,
            onTap: onFollow,
          ),
        ],
      ),
    );
  }

  /// 🔘 عنصر أيقونة + نص
  Widget _actionItem({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      splashColor: color.withOpacity(0.2),
      highlightColor: color.withOpacity(0.1),
      child: Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: color.withOpacity(0.12),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
