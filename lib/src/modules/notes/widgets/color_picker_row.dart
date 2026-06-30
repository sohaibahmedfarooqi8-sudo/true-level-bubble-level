import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notes_controller.dart';

class ColorPickerRow extends StatelessWidget {
  const ColorPickerRow({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotesController>();

    return Obx(
      () => Row(
        children: controller.colorOptions.map((color) {
          final bool isSelected = controller.selectedColor.value == color;

          return GestureDetector(
            onTap: () => controller.selectColor(color),
            child: Container(
              margin: const EdgeInsets.only(right: 14),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.black : Colors.transparent,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          );
        }).toList(),
      ),
    );
  }
}
