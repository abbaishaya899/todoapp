import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'todo.g.dart';

@HiveType(typeId: 0)
class Todo extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String description;

  @HiveField(3)
  late bool isCompleted;

  @HiveField(4)
  late String priority; // 'high', 'medium', 'low'

  @HiveField(5)
  late String category; // 'Work', 'Personal', 'Urgent', etc.

  @HiveField(6)
  late DateTime createdAt;

  @HiveField(7)
  DateTime? dueDate;

  Todo({
    String? id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    this.priority = 'medium',
    this.category = 'Personal',
    DateTime? createdAt,
    this.dueDate,
  }) {
    this.id = id ?? const Uuid().v4();
    this.createdAt = createdAt ?? DateTime.now();
  }
}
