import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileTabs extends StatelessWidget {
  final int selected;
  final Function(int) onSelect;

  const ProfileTabs({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = ["posts".tr, "albums".tr];
    final primary = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        tabs.length,
        (index) => GestureDetector(
          onTap: () => onSelect(index),
          child: Column(
            children: [
              Text(
                tabs[index],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: selected == index
                      ? FontWeight.bold
                      : FontWeight.w400,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 3,
                width: 60,
                decoration: BoxDecoration(
                  color: selected == index ? primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
