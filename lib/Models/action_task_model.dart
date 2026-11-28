class ActionTaskModel 
{
  const ActionTaskModel({required this.status, required this.message});
  final bool status;
  final String message;
  factory ActionTaskModel.fromJson(Map<String, dynamic> json)
  {
    return ActionTaskModel(status: json["status"], message: json["message"]);
  }
}