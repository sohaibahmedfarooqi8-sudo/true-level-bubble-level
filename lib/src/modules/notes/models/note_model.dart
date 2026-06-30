import 'package:flutter/material.dart';

class NoteModel {
  String id;
  String title;
  String content;
  Color colorTag;
  DateTime date;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.colorTag,
    required this.date,
  });

  // ── Convert to JSON for shared_preferences storage ──
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
        'colorValue': colorTag.toARGB32(),
        'date': date.toIso8601String(),
      };

  factory NoteModel.fromJson(Map<String, dynamic> json) => NoteModel(
        id: json['id'],
        title: json['title'],
        content: json['content'],
        colorTag: Color(json['colorValue']),
        date: DateTime.parse(json['date']),
      );
}