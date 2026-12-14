import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/core/widgets/app_form_field.dart';
import 'package:doto_app/core/widgets/messages.dart';
import 'package:doto_app/pages/tasks/task_create_controller.dart';
import 'package:doto_app/pages/tasks/task_widgets/button_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

class TaskCreatePage extends StatefulWidget {

  const TaskCreatePage({ super.key });

  @override
  State<TaskCreatePage> createState() => _TaskCreatePageState();
}

class _TaskCreatePageState extends State<TaskCreatePage> {
  final discriptionEC = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    discriptionEC.dispose();
    super.dispose();
  }
   @override
   Widget build(BuildContext context) {
  final _controller = context.read<TaskCreateController>();

  if(_controller.value is LoadingState){
    Loader.show(context);
  }

  if(_controller.value is ErrorState || _controller.value is SuccessState){
    Loader.hide();
  }

       return Scaffold(
           appBar: AppBar(
            automaticallyImplyLeading: false,
            iconTheme:IconThemeData(color: context.primary, size: MediaQuery.of(context).size.width * 0.07),
            actions: [IconButton(icon: Icon(Icons.close),
              onPressed: (){
                Navigator.of(context).pop();
              }
            )],
          ),
          floatingActionButton: FloatingActionButton.extended(
            label: Text('Guardar Task', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.white),),
            backgroundColor: context.primary,
            onPressed: ()async {

              bool? isValid = formKey.currentState?.validate() ?? false;

              if (isValid) {
              if (_controller.selectedDate != null) {
                await _controller.saveTask(discriptionEC.text);
                Navigator.of(context).pop();
              }else{
                Messages.of(context).showError('Selecione uma data');
              } 
              }
            },),
           body: Form(
            key: formKey,
             child: Container(
              margin: EdgeInsets.symmetric(horizontal: 30),
               child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Text('Criar Atividade', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.grey, fontWeight: FontWeight.bold),)),
                  SizedBox(height: 40,),
                  AppFormField(
                    label: '',
                    controller: discriptionEC,  
                    validator: Validatorless.required('O campo é obrigatorio'),
                  ),
                  SizedBox(height: 20,),
                  ButtonCalendar()
                ],
               ),
             ),
           ),
       );
  }
}