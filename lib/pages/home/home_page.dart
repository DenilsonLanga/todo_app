import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/core/widgets/todo_user_drawer.dart';
import 'package:doto_app/models/filter_name_enum.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:doto_app/pages/home/home_widgets/home_filters.dart';
import 'package:doto_app/pages/home/home_widgets/home_header.dart';
import 'package:doto_app/pages/home/home_widgets/home_tasks.dart';
import 'package:doto_app/pages/home/home_widgets/home_week_filter.dart';
import 'package:doto_app/pages/tasks/task_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  final HomeController _controller;
  const HomePage({ super.key, required HomeController controller }): _controller = controller;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    //widget._controller.loadTasks();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) { 
        context.read<HomeController>().loadTasks();
        context.read<HomeController>().changeFilter(FilterNameEnum.today);
        //context.read<HomeController>().filterWeekTasks(context.read<HomeController>().weekTasks.startDate);
        
      }
    );
  }

  void _goToCreateTask(BuildContext context)async{
   await Navigator.push(context, MaterialPageRoute(builder: (context) => TaskModule().getPage('task/create', context),));
   widget._controller.updateTasks();
  }

   @override
   Widget build(BuildContext context) {
  final homeController = context.watch<HomeController>();

if(homeController.value is LoadingState)  {
    Loader.show(context);
  }

if(homeController.value is ErrorState || homeController.value is SuccessState){
    Loader.hide();
  }
       return Scaffold(
           appBar: AppBar(
            iconTheme:IconThemeData(color: context.primary,size: MediaQuery.of(context).size.width * 0.07 ),
            backgroundColor: Color(0xFFFAFBFE),
            actions: [
              PopupMenuButton(
                icon: Icon(Icons.filter_alt),
                itemBuilder: (context) => [
                  PopupMenuItem(child: Text('Mostrar tarefas concluidas'))
                ],)
            ],
           ),
           floatingActionButton: FloatingActionButton(
            backgroundColor: context.primary,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
            onPressed: (){
              _goToCreateTask(context);
            },
            child: Icon(Icons.add,color: Colors.white,),
            ),
           backgroundColor: Color(0xFFFAFBFE),
           drawer: TodoUserDrawer(),
           body: LayoutBuilder(builder: (context, constraints) {
             return SingleChildScrollView(
              child: ConstrainedBox(constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
                minWidth: constraints.maxWidth
              ),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeHeader(),
                    HomeFilters(),
                    HomeWeekFilter(),
                    HomeTasks(),
                  ],
                ),
              ),
              ),
             );
           },)
       );
  }
}