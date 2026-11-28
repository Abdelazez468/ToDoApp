import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/Customs/Onelist_Custom.dart';
import 'package:todo_app/Providers/TaskProvider.dart';
import 'package:todo_app/Screens/AddTask.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Todo List")),

        backgroundColor: Colors.cyanAccent,
      ),
      body: Consumer<Taskprovider>(
        builder: (context, Provider, child) {
          if (Provider.isloading) {
            return Center(
              child: CircularProgressIndicator(color: Colors.cyanAccent),
            );
          } else if (Provider.ErrorMassage != null) {
            return Center(child: Text(Provider.ErrorMassage.toString()));
          } else {
            return ListView.builder(
              itemCount: Provider.Tasks.length,
              itemBuilder: (context, index) {
                final task = Provider.Tasks[index];
                return OnelistCustom(
                  isCompleted: task['isCompleted'],
                  title: task['title'],
                  id: task['id'],
                );
              },
            );
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Addtask();
            },
          );
        },
        backgroundColor: Colors.cyanAccent,
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
