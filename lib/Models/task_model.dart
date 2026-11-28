class TaskModel 
{
  const TaskModel({required this.message, required this.status, required this.todoList});
  final bool status;
  final String message;
  final List<dynamic> todoList;
  factory TaskModel.fromJson(Map<String, dynamic> json)
  {
    return TaskModel(message: json["message"], status: json["status"], todoList: json["todoList"]);
  }
}