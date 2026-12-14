  import 'package:doto_app/core/auth/auth_controller.dart';
import 'package:doto_app/core/database/sqlite_connection_factory.dart';
import 'package:doto_app/main_widget.dart';
import 'package:doto_app/repositories/user/user_repository.dart';
import 'package:doto_app/repositories/user/user_repository_impl.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:doto_app/services/user/user_service_impl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class App extends StatelessWidget {
  const App({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (context) => FirebaseAuth.instance),
        Provider<UserRepository>(create: (context) => UserRepositoryImpl(firebaseAuth: context.read<FirebaseAuth>())),
        Provider<UserService>(create: (context) => UserServiceImpl(userRepository: context.read())),
        ChangeNotifierProvider(create: (context) => AuthController(firebaseAuth: context.read<FirebaseAuth>(), userService: context.read<UserService>())..loadListeners(),lazy: false,),
        Provider(create: (context) => SqliteConnectionFactory(), lazy: false,),
      ],
      child: MainWidget()
      );
  }
}

