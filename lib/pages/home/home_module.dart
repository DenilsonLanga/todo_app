
import 'package:doto_app/core/database/sqlite_connection_factory.dart';
import 'package:doto_app/core/modules/todo_list_module.dart';
import 'package:doto_app/pages/home/home_controller.dart';
import 'package:doto_app/pages/home/home_page.dart';
import 'package:doto_app/repositories/task/task_repository.dart';
import 'package:doto_app/repositories/task/task_repository_impl.dart';
import 'package:doto_app/services/task/task_service.dart';
import 'package:doto_app/services/task/task_service_impl.dart';
import 'package:provider/provider.dart';

class HomeModule extends TodoListModule{
  HomeModule(): super(
    providers: [
      //Provider(create: (context) => SqliteConnectionFactory(),),
      Provider<TaskRepository>(create: (context) => TaskRepositoryImpl(sqliteConnectionFactory: context.read<SqliteConnectionFactory>()),),
      Provider<TaskService>(create: (context) => TaskServiceImpl(taskRepository: context.read<TaskRepository>()),),
      ChangeNotifierProvider<HomeController>(create: (context) => HomeController(taskService: context.read<TaskService>()),)
    ],
    routers: {
      '/home': (context) => HomePage(controller: context.read(),)
    }
  );
}