import 'package:bubble_level_app/src/modules/menu/model/menu_item_model.dart';
import 'package:flutter/material.dart';

class MenuTileWidget extends StatelessWidget {
  final MenuItemModel item;

  const MenuTileWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F5F9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          item.iconPath != null
              ? Image.asset(item.iconPath!, height: 24, width: 24)
              : Icon(
                  item.icon,
                  size: 24,
                  color: const Color.fromARGB(221, 12, 73, 240),
                ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              item.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
