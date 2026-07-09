import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/notes_controller.dart';
import '../widgets/note_card.dart';
import '../widgets/notes_empty_state.dart';

class NotesListView extends GetView<NotesController> {
  const NotesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: Obx(() {
        if (controller.notes.isEmpty) {
          return const NotesEmptyState();
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 12, bottom: 90),
          itemCount: controller.notes.length,
          itemBuilder: (context, index) {
            final note = controller.notes[index];
            return NoteCard(
              note: note,
              onTap: () {
                controller.openForEdit(note);
                Get.toNamed(AppRoutes.writeNote);
              },
              onDelete: () => controller.deleteNote(note.id),
            );
          },
        );
      }),
      floatingActionButton: _buildAddButton(),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.backgroundDark),
        onPressed: FeatureBackHandler.goBack,
      ),
      title: const Text(
        'Notes',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () {
        controller.openForCreate();
        Get.toNamed(AppRoutes.writeNote);
      },
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primaryBlue, AppColors.primaryYellow],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryBlue.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 26),
      ),
    );
  }
}
