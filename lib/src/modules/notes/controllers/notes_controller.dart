import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note_model.dart';

class NotesController extends GetxController {
  static const String _storageKey = 'saved_notes';

  final RxList<NoteModel> notes = <NoteModel>[].obs;

  // ── Write screen state ──
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final Rx<Color> selectedColor = Rx<Color>(const Color(0xFF1F83FF));
  String? editingNoteId; // null = creating new note

  final List<Color> colorOptions = const [
    Color(0xFFFECD3F), // yellow
    Color(0xFF1F83FF), // blue
    Color(0xFF4CAF50), // green
    Color(0xFFE91E63), // pink
  ];

  @override
  void onInit() {
    super.onInit();
    loadNotes();
  }

  // ── Persistence ──
  Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString(_storageKey);
    if (saved != null) {
      final List<dynamic> decoded = jsonDecode(saved);
      notes.value = decoded.map((e) => NoteModel.fromJson(e)).toList();
    }
  }

  Future<void> _persistNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  // ── Write screen setup ──
  void openForCreate() {
    editingNoteId = null;
    titleController.clear();
    contentController.clear();
    selectedColor.value = colorOptions.first;
  }

  void openForEdit(NoteModel note) {
    editingNoteId = note.id;
    titleController.text = note.title;
    contentController.text = note.content;
    selectedColor.value = note.colorTag;
  }

  void selectColor(Color color) => selectedColor.value = color;

  // ── Save (create or update) ──
  Future<void> saveNote() async {
    final String title = titleController.text.trim();
    final String content = contentController.text.trim();

    if (title.isEmpty && content.isEmpty) {
      Get.back();
      return;
    }

    if (editingNoteId == null) {
      // create new
      notes.add(
        NoteModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title.isEmpty ? 'Untitled' : title,
          content: content,
          colorTag: selectedColor.value,
          date: DateTime.now(),
        ),
      );
    } else {
      // update existing
      final index = notes.indexWhere((n) => n.id == editingNoteId);
      if (index != -1) {
        notes[index].title = title.isEmpty ? 'Untitled' : title;
        notes[index].content = content;
        notes[index].colorTag = selectedColor.value;
        notes.refresh();
      }
    }

    await _persistNotes();
    Get.back();
  }

  Future<void> deleteNote(String id) async {
    notes.removeWhere((n) => n.id == id);
    await _persistNotes();
  }
}
