import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:practice2/Models/action_task_model.dart';
import 'package:practice2/Models/task_model.dart';
import 'package:practice2/Services/task_service.dart';

class TaskProvider extends ChangeNotifier {
  TaskModel? taskModel;
  ActionTaskModel? createTaskModel;
  ActionTaskModel? deleteTaskModel;
  ActionTaskModel? updateTaskModel;
  Future getTasksProivder() async {
    taskModel = await TaskService.getTasks();
    notifyListeners();
  }

  Future createTaskprovider({
    required String title,
    String? descrpition,
  }) async {
    createTaskModel = await TaskService.createTask(
      title: title,
      description: descrpition,
    );
  }

  Future deleteTaskProvider({required int id}) async {
    deleteTaskModel = await TaskService.deleteTask(id: id);
  }

  Future updateTaskProvider({
    required int id,
    required String title,
    String? description,
  }) async {
    updateTaskModel = await TaskService.updateTask(
      id: id,
      title: title,
      description: description,
    );
  }
}
