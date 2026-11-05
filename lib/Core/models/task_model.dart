import 'package:hive/hive.dart';
part 'task_model.g.dart';

@HiveType(typeId: 2)
class TaskModel {
  @HiveField(0)
  String? title;
  @HiveField(1)
  String? description;
  @HiveField(2)
  String? date;
  @HiveField(3)
  String? startTime;
  @HiveField(4)
  String? endTime;
  @HiveField(5)
  int? color;
  @HiveField(6)
  bool? isCompleted;

  TaskModel({
    this.title,
    this.description,
    this.date,
    this.startTime,
    this.endTime,
    this.color,
    this.isCompleted = false,
  });
}