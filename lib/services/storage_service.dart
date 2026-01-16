import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo.dart';

class StorageService {
  static const String boxName = 'todos';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TodoAdapter());
    await Hive.openBox<Todo>(boxName);
  }

  static Box<Todo> get box => Hive.box<Todo>(boxName);

  static List<Todo> getAllTodos() {
    return box.values.toList();
  }

  static Future<void> addTodo(Todo todo) async {
    await box.put(todo.id, todo);
  }

  static Future<void> updateTodo(Todo todo) async {
    await todo.save();
  }

  static Future<void> deleteTodo(String id) async {
    await box.delete(id);
  }

  static Future<void> clearAll() async {
    await box.clear();
  }
}
