import 'package:doto_app/core/database/sqlite_adm_connection.dart';
import 'package:doto_app/core/navigator/todo_list_navigator.dart';
import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/pages/auth/auth_module.dart';
import 'package:doto_app/pages/home/home_module.dart';
import 'package:doto_app/pages/splash/splash_page.dart';
import 'package:flutter/material.dart';

class MainWidget extends StatefulWidget {

  const MainWidget({ super.key });

  @override
  State<MainWidget> createState() => _MainWidgetState();
}

class _MainWidgetState extends State<MainWidget> {
  final sqliteAdm = SqliteAdmConnection();

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(sqliteAdm);
    super.initState();

  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(sqliteAdm);
    super.dispose();
  }

   @override
   Widget build(BuildContext context) {
       return MaterialApp(
        theme: AppThemeConfig.myTheme,
        debugShowCheckedModeBanner: false,
        navigatorKey: TodoListNavigator.navegatorKey,
        //initialRoute: '/login',
         home: SplashPage(),
         routes: {
          ...AuthModule().allRoutes,
          ...HomeModule().allRoutes
         },
       );
  }
}