import 'package:doto_app/models/filter_name_enum.dart';
import 'package:doto_app/models/tasks_model.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:doto_app/pages/home/home_widgets/tasks.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTasks extends StatelessWidget {

  const HomeTasks({ super.key });

   @override
   Widget build(BuildContext context) {
       return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30,),
          Selector<HomeController,String>(
          selector: (context, controller) => controller.filterNameSelected.description, 
          builder: (context, value, child) => Text('TASK\'S $value', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey))
          ), 
          ...context.select<HomeController, List<TasksModel>>((controller) => controller.allFilteredTasks).map((task) => Tasks(task: task,),),
        ],
       );
  }
}