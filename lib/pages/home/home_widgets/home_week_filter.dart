import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/models/filter_name_enum.dart';
import 'package:doto_app/models/week_tasks_model.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeWeekFilter extends StatelessWidget {

  const HomeWeekFilter({ super.key });

   @override
   Widget build(BuildContext context) {
       return Visibility(
        visible: context.select<HomeController,bool>((controller) => controller.filterNameSelected == FilterNameEnum.week),
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            Text('DIA DA SEMANA',  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),),
            SizedBox(height: 10,),
            Selector<HomeController, WeekTasksModel>(
              selector: (context, controller) => controller.weekTasks,
              builder: (context, weektask, child) {
              return DatePicker(
              weektask.startDate,
              initialSelectedDate: weektask.startDate,
              locale: 'PT-BR',
              selectionColor: context.primary,
              selectedTextColor: Colors.white,
              daysCount: 7,
              height: 90,
              onDateChange: (selectedDate) => context.read<HomeController>().filterWeekTasks(selectedDate),
            );
              }, 
              )
          ],
         ),
       );
  }
}