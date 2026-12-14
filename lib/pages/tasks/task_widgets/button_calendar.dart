import 'package:doto_app/pages/tasks/task_create_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ButtonCalendar extends StatelessWidget {
  final dateFormat = DateFormat('dd/MM/yyyy');
  ButtonCalendar({ super.key });

   @override
   Widget build(BuildContext context) {
  final _controller = context.read<TaskCreateController>();
  

       return InkWell(
        onTap: () async{

          var lastDate = DateTime.now();
          lastDate = lastDate.add(Duration(days: 10*365));

          final DateTime? selectedDate = await showDatePicker(
            context: context, 
            firstDate: DateTime.now().subtract(Duration(days: 7)), 
            lastDate: lastDate);

            if (selectedDate != null) {
             _controller.selectedDate = selectedDate;
            }
            
        },
         child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
             mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.today,color: Colors.grey,),
              SizedBox(width: 10,),
              Selector<TaskCreateController, DateTime?>(
                selector: (context, controller) => controller.selectedDate, 
                builder: (context, selectedDate, child) {
                  if (selectedDate != null) {
                    return Text('${dateFormat.format(selectedDate)}', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),);
                  }else{
                    return Text('SELECIONAR UMA DATA', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),);
                  }
                  
                },
              )
            ],
          ),
         ),
       );
  }
}