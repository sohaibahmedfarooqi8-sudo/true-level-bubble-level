import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../models/note_model.dart';

class NoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 236, 236, 236),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildColorDot(),
                const SizedBox(width: 10),
                Expanded(child: _buildTextContent()),
              ],
            ),
            Positioned(right: 0, bottom: 0, child: _buildDeleteButton()),
          ],
        ),
      ),
    );
  }

  Widget _buildColorDot() {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: note.colorTag, shape: BoxShape.circle),
      ),
    );
  }

  Widget _buildTextContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                note.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.backgroundDark,
                ),
              ),
            ),
            Text(
              DateFormat('dd/MM/yyyy').format(note.date),
              style: TextStyle(
                fontSize: 10,
                color: AppColors.grey.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          note.content,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.grey.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildDeleteButton() {
    return GestureDetector(
      onTap: onDelete,
      child: Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          color: Color(0xFFE63946),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.delete_outline, size: 14, color: Colors.white),
      ),
    );
  }
}
