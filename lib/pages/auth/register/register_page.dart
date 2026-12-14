import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/core/ui/btn_style.dart';
import 'package:doto_app/core/widgets/app_form_field.dart';
import 'package:doto_app/core/widgets/no_connection.dart';
import 'package:doto_app/core/widgets/todo_app_logo.dart';
import 'package:doto_app/pages/auth/register/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

class RegisterPage extends StatefulWidget {

  const RegisterPage({ super.key });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final registerKey = GlobalKey<FormState>();
  final emailEC = TextEditingController();
  final senhaEC = TextEditingController();
  final confirmarSenhaEC = TextEditingController();

@override
void dispose() {
  emailEC.dispose();
  senhaEC.dispose();
  confirmarSenhaEC.dispose();
  super.dispose();
}

   @override
   Widget build(BuildContext context) {
    final registerState = context.watch<RegisterController>();
    Widget? child;

  if(registerState.value is LoadingState)  {
    child = Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary,));
  }

  if(registerState.value is ErrorState){
    final error = registerState.value as ErrorState;

    if(error.message == 'Ops!... Tente verificar se tem conexão a rede'){
      child = NoConnection(
        message: error.message, 
        btn: ElevatedButton(
          style: btnStyle(context),
          onPressed: (){
            registerState.value = InitialState();
          }, child: Text('Try again')));
    }
  }
    
       return Scaffold(
           appBar: AppBar(
            backgroundColor: Colors.white,
            shape:Border(bottom: BorderSide(width: 1.0, color: Colors.grey.withAlpha(100))),
            title:
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10,),
                Text('Todo List',style: TextStyle(fontSize: 15, color: Theme.of(context).colorScheme.primary),),
                Text('Cadastro',style: TextStyle(fontSize: 18, color:  Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),),
                SizedBox(height: 10,)
              ],
            )
          ),
           body:  LayoutBuilder(builder: (context, constraints) {
             return SingleChildScrollView(
              child: ConstrainedBox(constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
                minWidth: constraints.maxWidth,
              ),
              child:  IntrinsicHeight(
                child: child ?? Column(
                  children: [
                    TodoAppLogo(),
                    Padding(padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: Form(key: registerKey, child: Column(
                      children: [
                        AppFormField(label: 'E-mail', controller: emailEC,validator: Validatorless.multiple([Validatorless.required('Este campo é obrigatório'), Validatorless.email('O e-mail introduzido é inválido.')]),),
                        SizedBox(height: 20,),
                        AppFormField(label: 'Senha', controller: senhaEC, isObscured: true,validator: Validatorless.multiple([Validatorless.required('Este campo é obrigatório'), Validatorless.min(6, 'A sua senha deve ter no mínimo 6 caracteres.')]),),
                        SizedBox(height: 20,),
                        AppFormField(label: 'Confirmar Senha', controller: confirmarSenhaEC, isObscured: true,validator: Validatorless.multiple([Validatorless.required('Este campo é obrigatório'), Validatorless.compare(senhaEC, 'As senhas não são iguais.')],),),
                        SizedBox(height: 30,),
                        SizedBox(
                          width: constraints.maxWidth*.7,
                          child: ElevatedButton(
                            style: btnStyle(context),
                            onPressed: () async{
                              registerKey.currentState?.validate();
                              await registerState.signUser(emailEC.text, senhaEC.text);
                              if(mounted && registerState.value is! ErrorState){
                                Navigator.of(context).pop();
                              }
                            }, 
                            child: Text('Cadastrar'),
                          ),
                        )
                      ],
                    )),
                    )
                  ],
                ),
              ),
              ),
             );
           },),
       );
  }
}