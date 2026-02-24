class TaskModel {
  final int id;
  final String taskName;
  final String taskDescription;
  final bool isPriority;
  bool isChecked;

  TaskModel({
    required this.id,
    required this.taskName,
    required this.taskDescription,
    required this.isPriority,
    this.isChecked = false,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json["id"],
      taskName: json["taskName"],
      taskDescription: json["taskDescription"],
      isPriority: json["isPriority"],
      isChecked: json["isChecked"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "taskName": taskName,
      "taskDescription": taskDescription,
      "isPriority": isPriority,
      "isChecked": isChecked,
    };
  }
}
