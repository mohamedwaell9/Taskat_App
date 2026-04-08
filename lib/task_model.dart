import 'package:flutter/material.dart';

class TaskModel {
  final String title;
  final String description;
  final String date;
  final String startTime;
  final String endTime;
  final int color;
  final bool isCompleted;

  TaskModel({
    required this.title,
    required this.description,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.color,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'color': color,
      'isCompleted': isCompleted,
    };
  }
}