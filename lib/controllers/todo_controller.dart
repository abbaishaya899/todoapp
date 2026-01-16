import 'package:get/get.dart';
import '../models/todo.dart';
import '../services/storage_service.dart';

class TodoController extends GetxController {
  var todos = <Todo>[].obs;
  var filteredTodos = <Todo>[].obs;
  var searchQuery = ''.obs;
  var selectedCategory = 'All'.obs;

  @override
  void onInit() {
    loadTodos();
    super.onInit();
  }

  void loadTodos() {
    todos.assignAll(StorageService.getAllTodos());
    filterTodos();
  }

  void filterTodos() {
    var result = todos.where((todo) {
      bool matchesSearch =
          todo.title.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          todo.description.toLowerCase().contains(
            searchQuery.value.toLowerCase(),
          );
      bool matchesCategory =
          selectedCategory.value == 'All' ||
          todo.category == selectedCategory.value;
      return matchesSearch && matchesCategory;
    }).toList();

    // Sort by completion and then by date
    result.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      return b.createdAt.compareTo(a.createdAt);
    });

    filteredTodos.assignAll(result);
  }

  Future<void> addTodo(
    String title,
    String description,
    String priority,
    String category,
    DateTime? dueDate,
  ) async {
    final todo = Todo(
      title: title,
      description: description,
      priority: priority,
      category: category,
      dueDate: dueDate,
    );
    await StorageService.addTodo(todo);
    todos.add(todo);
    filterTodos();
  }

  Future<void> toggleTodo(Todo todo) async {
    todo.isCompleted = !todo.isCompleted;
    await StorageService.updateTodo(todo);
    loadTodos();
  }

  Future<void> deleteTodo(String id) async {
    await StorageService.deleteTodo(id);
    todos.removeWhere((t) => t.id == id);
    filterTodos();
  }

  void updateSearch(String query) {
    searchQuery.value = query;
    filterTodos();
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
    filterTodos();
  }
}
