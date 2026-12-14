
import 'package:doto_app/core/modules/todo_list_module.dart';
import 'package:doto_app/pages/auth/login/login_controller.dart';
import 'package:doto_app/pages/auth/login/login_page.dart';
import 'package:doto_app/pages/auth/register/register_controller.dart';
import 'package:doto_app/pages/auth/register/register_page.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:doto_app/services/user/user_service_impl.dart';
import 'package:provider/provider.dart';

class AuthModule extends TodoListModule {
  AuthModule(): super(
    providers: [
      ChangeNotifierProvider<LoginController>(create: (context) => LoginController(userService: context.read<UserService>())),
      ChangeNotifierProvider<RegisterController>(create: (context) => RegisterController(userService: context.read<UserService>()))
      ],
    routers: {
      "/login": (context) => LoginPage(),
      "/register": (context) => RegisterPage()
    },
  );
  
}