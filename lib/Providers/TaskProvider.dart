import 'package:material_ui/material_ui.dart';
import 'package:todo_app/Services/TaskService.dart';

class Taskprovider extends ChangeNotifier {
  final Taskservice Service = Taskservice();
  bool isloading = false;
  String? ErrorMassage;
  List<dynamic> Tasks = [];

  Future<void> GetTasks_Provider() async {
    isloading = true;
    ErrorMassage = null;
    notifyListeners();
    try {
      final response = await Service.Get_Tasks();
      Tasks = response.todoList;
    } catch (e) {
      ErrorMassage = e.toString();
    } finally {
      isloading = false;
      notifyListeners();
    }

    isloading = false;
    notifyListeners();
  }

  Future<void> AddTasks_Provider(String title) async {
    isloading = true;
    ErrorMassage = null;
    notifyListeners();
    try {
      final response = await Service.Add_Task(title);
    } catch (e) {
      ErrorMassage = e.toString();
    } finally {
      isloading = false;
      notifyListeners();
    }

    isloading = false;
    GetTasks_Provider();
    notifyListeners();
  }

  Future<void> EditTasks_Provider(int id, String title) async {
    isloading = true;
    ErrorMassage = null;
    notifyListeners();
    try {
      final response = await Service.Edit_Task(id, title);
    } catch (e) {
      ErrorMassage = e.toString();
    } finally {
      isloading = false;
      notifyListeners();
    }

    isloading = false;
    GetTasks_Provider();
    notifyListeners();
  }

  Future<void> DeleteTasks_Provider(int id) async {
    isloading = true;
    ErrorMassage = null;
    notifyListeners();
    try {
      final response = await Service.delete_Task(id);
    } catch (e) {
      ErrorMassage = e.toString();
    } finally {
      isloading = false;
      notifyListeners();
    }

    isloading = false;
    GetTasks_Provider();
    notifyListeners();
  }
}
