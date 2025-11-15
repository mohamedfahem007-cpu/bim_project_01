import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WhatsAppIcon extends StatelessWidget {
  const WhatsAppIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/whatsapp.svg',
      colorFilter: const ColorFilter.mode(Colors.green, BlendMode.srcIn),
      width: 24,
      height: 24,
    );
  }
}
