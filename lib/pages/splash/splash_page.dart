import 'package:doto_app/core/widgets/todo_app_logo.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {

  const SplashPage({ super.key });

   @override
   Widget build(BuildContext context) {
       return Scaffold(
           body: Center(
            child: TodoAppLogo(),
           ),
       );
  }
}