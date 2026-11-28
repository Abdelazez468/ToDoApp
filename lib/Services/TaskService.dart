import 'package:dio/dio.dart';
import 'package:todo_app/Models/TaskModel.dart';

class Taskservice {
  Dio dio = Dio();
  String BaseUrl = 'https://mytodoapi.runasp.net/api/TodoItems/';

  Future<Taskmodel> Get_Tasks() async {
    final Response = await dio.get(BaseUrl);
    return Taskmodel.fromjson(Response.data);
  }

  Future<void> Add_Task(String title) async {
    final Response = await dio.post(BaseUrl, data: {"title": title});
  }

  Future<void> Edit_Task(int id, String title) async {
    final Response = await dio.put(BaseUrl + '$id', data: {"title": title});
  }

  Future<void> delete_Task(int id) async {
    final Response = await dio.delete(BaseUrl + '$id');
  }
}
