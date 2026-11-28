import 'package:dio/dio.dart';
import 'package:practice2/Models/action_task_model.dart';
import 'package:practice2/Models/task_model.dart';

class TaskService {
  static Dio dio = Dio();
  static Future<TaskModel> getTasks() async {
    try {
      Response response = await dio.get(
        "https://mytodoapi.runasp.net/api/TodoItems/",
      );
      return TaskModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }

  static Future<ActionTaskModel> createTask({
    required String title,
    String? description,
  }) async {
    try {
      Response response = await dio.post(
        "https://mytodoapi.runasp.net/api/TodoItems/",
        data: {"Title": title, "description": description},
      );
      return ActionTaskModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }

  static Future<ActionTaskModel> deleteTask({required int id}) async {
    try {
      Response response = await dio.delete(
        "https://mytodoapi.runasp.net/api/TodoItems/$id",
      );
      return ActionTaskModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }

  static Future<ActionTaskModel> updateTask({
    required int id,
    required String title,
    String? description,
  }) async {
    try
    {
      Response response = await dio.put(
      "https://mytodoapi.runasp.net/api/TodoItems/$id",
      data: {"Title": title, "description": description},
    );
    return ActionTaskModel.fromJson(response.data);
    } on DioException catch(exception)
    {
      throw Exception(exception);
    } catch(exception)
    {
      throw Exception(exception);
    }
  }
}
