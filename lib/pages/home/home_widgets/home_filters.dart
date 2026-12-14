import 'package:doto_app/models/filter_name_enum.dart';
import 'package:doto_app/models/total_tasks_model.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:doto_app/pages/home/home_widgets/card_filter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeFilters extends StatelessWidget {

  const HomeFilters({ super.key });

   @override
   Widget build(BuildContext context) {
    final selectTask = context.select<HomeController,TotalTasksModel?>;
       return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('FILTROS', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
          SizedBox(height:  10,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                CardFilter(filterLabel: 'Hoje', filterName: FilterNameEnum.today, totalTasksModel: selectTask((controller) => controller.totalTasksToday,),),
                CardFilter(filterLabel: 'Amanhã', filterName: FilterNameEnum.tomorrow, totalTasksModel: selectTask((controller) => controller.totalTasksTomorrow,),),
                CardFilter(filterLabel: 'Semana', filterName: FilterNameEnum.week, totalTasksModel: selectTask((controller) => controller.totalTasksWeek,),),
              ],
            ),
          )
        ]
       );
  }
}