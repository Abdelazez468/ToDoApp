import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/Providers/TaskProvider.dart';

class Edittask extends StatelessWidget {
  int id;
  Edittask({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    TextEditingController titleCTRL = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Edit Task")),

      body: Consumer<Taskprovider>(
        builder: (context, provider, child) {
          child:
          return Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Title"),
                ),
                controller: titleCTRL,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Title is required";
                  }

                  return null;
                },
              ),

              SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  provider.EditTasks_Provider(id, titleCTRL.text);
                },
                child: Text("Edit"),
              ),
            ],
          );
        },
      ),
    );
  }
}
