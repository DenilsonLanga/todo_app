import 'package:doto_app/core/auth/auth_controller.dart';
import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:doto_app/core/widgets/messages.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:provider/provider.dart';

class TodoUserDrawer extends StatelessWidget {
  final nameVN = ValueNotifier<String>('');

   TodoUserDrawer({ super.key });
   @override
   Widget build(BuildContext context) {
       return Drawer(
        child: ListView(
          children: [
            DrawerHeader(decoration: BoxDecoration(color: context.primary.withAlpha(50)), duration: Duration(seconds: 2),
              child: 
              Row(children: [
                Selector<AuthController,String>(
                selector: (context, authController) => authController.user?.photoURL ?? 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.shutterstock.com%2Fsearch%2Fdefault-avatar-profile-icon&psig=AOvVaw3jbskOkIZ-WK4cxnbDGPjm&ust=1758619168627000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCNDJ-4yF7I8DFQAAAAAdAAAAABAE',
                builder: (context, url, child) => CircleAvatar(backgroundImage: NetworkImage(url),radius: 30,),),
                Padding(padding: EdgeInsets.all(8),
                  child: Selector<AuthController,String>(
                    selector: (context, authController) => authController.user?.displayName ?? 'No Name' ,
                    builder: (context, name, child) => Text(name, style: TextStyle(color: context.primary)),), ),
                
              ],)
            ),
            ListTile(
              title: Text('Alterar Nome'),
              onTap: () {
                showDialog(
                  context: context, 
                  builder: (context) {
                    return AlertDialog(
                      content: TextField(
                        keyboardType: TextInputType.text,
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],
                        onChanged: (value) => nameVN.value = value,
                      ),
                      actions: [
                        TextButton(
                          onPressed:() async{
                            final name = nameVN.value;
                            if(name.isEmpty){
                              Messages.of(context).showError('Nome Obrigatório');
                            }else{
                              Loader.show(context);
                              await context.read<UserService>().changeDisplayName(nameVN.value);
                              Loader.hide();
                              Navigator.of(context).pop();
                            }
                          } , 
                          child: Text('Alterar', style: TextStyle(color: context.primary))),
                        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Cancelar',style: TextStyle(color: Colors.red),)),
                      ],
                      );
                  },);
              },
            ),
            ListTile(
              title: Text('Sair', style: TextStyle(color: Colors.red),),
              onTap: () {
                
                context.read<AuthController>().logout();
              },
            )
          ],
        ),
       );
  }
}