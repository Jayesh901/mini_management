class TaskModel {
  final int id;
  String todo;
  bool completed;
  final int userId;

  TaskModel({
    required this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? 0,
      todo: json['todo'] ?? '',
      completed: json['completed'] ?? false,
      userId: json['userId'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'todo': todo,
      'completed': completed,
      'userId': userId,
    };
  }

  TaskModel copyWith({
    String? todo,
    bool? completed,
  }) {
    return TaskModel(
      id: id,
      todo: todo ?? this.todo,
      completed: completed ?? this.completed,
      userId: userId,
    );
  }
}
