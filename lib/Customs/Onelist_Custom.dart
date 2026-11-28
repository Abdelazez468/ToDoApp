import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/Providers/TaskProvider.dart';
import 'package:todo_app/Screens/EditTask.dart';

class OnelistCustom extends StatelessWidget {
  String title;
  bool isCompleted;
  int id;

  OnelistCustom({
    super.key,
    required this.isCompleted,
    required this.title,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return Edittask(id: id);
          },
        );
      },
      child: Consumer<Taskprovider>(
        builder: (context, provider, child) {
          return Card(
            elevation: 1,
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(title),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: isCompleted ? Colors.green : Colors.grey,
                    size: 23,
                  ),
                  InkWell(
                    onTap: () {
                      provider.DeleteTasks_Provider(id);
                    },
                    child: Icon(Icons.delete, color: Colors.red, size: 23),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
