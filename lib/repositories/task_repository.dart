import '../models/task.dart';

class TaskRepository {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Review Project Requirements',
      description: 'Go over all user requirements for the Mini Task Management App.',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.high,
      isCompleted: true,
    ),
    Task(
      id: '2',
      title: 'Implement Authentication',
      description: 'Create login screen with form validation and mock auth.',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      priority: TaskPriority.medium,
      isCompleted: false,
    ),
    Task(
      id: '3',
      title: 'Design Task CRUD',
      description: 'Implement add, edit, delete, and list view for tasks.',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      priority: TaskPriority.high,
      isCompleted: false,
    ),
  ];

  Future<List<Task>> getTasks() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(_tasks);
  }

  Future<Task> addTask(Task task) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _tasks.add(task);
    return task;
  }

  Future<Task> updateTask(Task updatedTask) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      return updatedTask;
    }
    throw Exception('Task not found');
  }

  Future<void> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _tasks.removeWhere((t) => t.id == id);
  }
}
