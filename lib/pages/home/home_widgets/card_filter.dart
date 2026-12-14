import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/models/filter_name_enum.dart';
import 'package:doto_app/models/total_tasks_model.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CardFilter extends StatelessWidget {
  final String filterLabel;
  final FilterNameEnum filterName;
  final TotalTasksModel? totalTasksModel;

  const CardFilter({ super.key, required this.filterLabel, required this.filterName, required this.totalTasksModel});

  double _getTaskCompletedPercent(){
    final totalTasks = totalTasksModel?.totalTasks ?? 0;
    final totalFinishedTasks = totalTasksModel?.totalFinishedTasks ?? 0;

    if (totalTasks == 0){
      return 0.0;
  }else{
    return totalFinishedTasks/totalTasks;
  }
  }

   @override
   Widget build(BuildContext context) {
    final isSelected = context.select<HomeController, bool>((contoller) => contoller.filterNameSelected == filterName,);
       return InkWell(
        onTap: () {
          context.read<HomeController>().changeFilter(filterName);
        },
         child: Container(
          constraints: BoxConstraints(minHeight: 120, maxWidth: 150),
          margin: EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: isSelected ? context.primary : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey.withAlpha(90))
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${totalTasksModel?.totalTasks ?? 0} Tasks', style: isSelected? TextStyle(color: Colors.white) : TextStyle(color: Colors.grey),),
                SizedBox(height: 10,),
                Text(filterLabel, 
                style: isSelected ? Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold) :
                Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.black, fontWeight: FontWeight.bold)
                ,),
                SizedBox(height: 10),
                TweenAnimationBuilder(
                  tween: Tween<double>(begin: 0.0, end: _getTaskCompletedPercent()),
                  duration: Duration(seconds: 1),
                  builder: (context, taskCompletedPercent, child) {
                    return LinearProgressIndicator(
                      value: taskCompletedPercent,
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                      backgroundColor: Theme.of(context).primaryColorLight,
                    );
                  },
                  ),
              ],
            ),
          ),
         ),
       );
  }
}