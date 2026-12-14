import 'package:doto_app/core/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {

  const HomeHeader({ super.key });

   @override
   Widget build(BuildContext context) {
       return Padding(
         padding: EdgeInsets.symmetric(vertical: 20),
         child: Selector<AuthController,String>(
           selector: (context, authController) => authController.user?.displayName ?? 'Sem Nome', 
           builder: (context, nome, child) => Text('Olá, $nome!',style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),),
                ),
       );
  }
}