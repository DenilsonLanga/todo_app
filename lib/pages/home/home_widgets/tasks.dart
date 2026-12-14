import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/models/tasks_model.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Tasks extends StatelessWidget {
  final TasksModel task;
  const Tasks({ super.key, required this.task });

   @override
   Widget build(BuildContext context) {
    final DateFormat dateFormat = DateFormat('dd/MM/yyyy');
    return Card(
            color: Colors.white,
            margin: EdgeInsets.symmetric(vertical: 10) ,
            child: ListTile(
              leading: Checkbox(
                value: task.finished,
                onChanged: (value) {
                  context.read<HomeController>().finishTask(task.id!,value ?? task.finished);
                }),
              title: Text('${task.description}', style: TextStyle(decoration: task.finished ? TextDecoration.lineThrough : null),),
              subtitle: Text(dateFormat.format(task.dateTime), style: TextStyle(decoration: task.finished ? TextDecoration.lineThrough : null)),
              trailing: IconButton(onPressed: (){
                context.read<HomeController>().deleteTask(task.id);
              }, icon: Icon(Icons.delete, color: context.primary,)),
            )
          );
  }
}