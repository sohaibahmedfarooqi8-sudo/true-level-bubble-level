import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/notes_controller.dart';
import '../widgets/color_picker_row.dart';

class WriteNoteView extends GetView<NotesController> {
  const WriteNoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.backgroundDark),
        onPressed: () => FeatureBackHandler.goBack(),
      ),
      title: const Text(
        'Write Notes',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: controller.saveNote,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryYellow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Save',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color.fromARGB(255, 12, 12, 12),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ColorPickerRow(),
          const SizedBox(height: 20),
          _buildTitleField(),
          const SizedBox(height: 4),
          _buildDateLabel(),
          const Divider(height: 24),
          _buildContentField(),
        ],
      ),
    );
  }

  Widget _buildTitleField() {
    return TextField(
      controller: controller.titleController,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.backgroundDark,
      ),
      decoration: InputDecoration(
        hintText: 'Note Title',
        hintStyle: TextStyle(color: AppColors.grey.withValues(alpha: 0.5)),
        border: InputBorder.none,
        isDense: true,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildDateLabel() {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        DateFormat('dd/MM/yyyy').format(DateTime.now()),
        style: TextStyle(
          fontSize: 11,
          color: AppColors.grey.withValues(alpha: 0.6),
        ),
      ),
    );
  }

  Widget _buildContentField() {
    return Expanded(
      child: TextField(
        controller: controller.contentController,
        maxLines: null,
        expands: true,
        textAlignVertical: TextAlignVertical.top,
        style: const TextStyle(fontSize: 14, color: AppColors.backgroundDark),
        decoration: InputDecoration(
          hintText: 'Enter your note..',
          hintStyle: TextStyle(color: AppColors.grey.withValues(alpha: 0.5)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
