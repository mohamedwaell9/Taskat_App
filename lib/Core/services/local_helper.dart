import 'package:hive/hive.dart';
import 'package:taskat/Core/models/task_model.dart';

class LocalHelper {
  static late Box userBox;
  static late Box taskBox;

  static const String kName = "name";
  static const String kImage = "image";
  static const String kMode = "mode";
  static const String kUpload = "upload";

  static Future<void> init() async {
    Hive.registerAdapter<TaskModel>(TaskModelAdapter());
    await Hive.openBox("userBox");
    userBox = Hive.box('userBox');
    await Hive.openBox("taskBox");
    taskBox = Hive.box('taskBox');
  }

  static Future<void> putUser(String key, dynamic value) async {
    await userBox.put(key, value);
  }

  static dynamic getUser(String key) {
    return userBox.get(key);
  }

  static Future<void> putTask(String key, TaskModel value) async {
    await taskBox.put(key, value);
  }

  static TaskModel? getTask(String key) {
    return taskBox.get(key);
  }

  static List<MapEntry<dynamic, TaskModel>> getTasksForDate(String date) {
    final tasks = <MapEntry<dynamic, TaskModel>>[];
    for (final entry in taskBox.toMap().entries) {
      final task = entry.value;
      if (task is TaskModel && task.date == date) {
        tasks.add(MapEntry(entry.key, task));
      }
    }
    return tasks;
  }

  static Future<void> deleteTask(dynamic key) async {
    await taskBox.delete(key);
  }

  static Future<void> updateTask(dynamic key, TaskModel task) async {
    await taskBox.put(key, task);
  }
}
