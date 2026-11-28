class Taskmodel {
  bool status;
  List<dynamic> todoList;

  Taskmodel({required this.status, required this.todoList});

  factory Taskmodel.fromjson(Map<String, dynamic> json) {
    return Taskmodel(status: json['status'], todoList: json['todoList']);
  }
}
