import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/core/ui/btn_style.dart';
import 'package:doto_app/core/widgets/app_form_field.dart';
import 'package:doto_app/core/widgets/messages.dart';
import 'package:doto_app/core/widgets/no_connection.dart';
import 'package:doto_app/core/widgets/todo_app_logo.dart';
import 'package:doto_app/pages/auth/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_overlay_loader/flutter_overlay_loader.dart';
import 'package:flutter_signin_button/button_list.dart';
import 'package:flutter_signin_button/button_view.dart';
import 'package:provider/provider.dart';
import 'package:validatorless/validatorless.dart';

class LoginPage extends StatefulWidget {

  const LoginPage({ super.key });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
final loginKey = GlobalKey<FormState>();
final emailEC = TextEditingController();
final passwordEC = TextEditingController();
final mailfocus = FocusNode();

  @override
  void dispose() {
    super.dispose();
    emailEC.dispose();
    passwordEC.dispose();
  }
   @override
   Widget build(BuildContext context) {
    final loginState = context.watch<LoginController>();
    Widget? child;



  if(loginState.value is LoadingState)  {
    Loader.show(context);
  }

  if(loginState.value is ErrorState){
    final error = loginState.value as ErrorState;
    Loader.hide();

    if(error.message == 'Ops!... Tente verificar se tem conexão a rede'){
      child = NoConnection(
        message: error.message, 
        btn: ElevatedButton(
          style: btnStyle(context),
          onPressed: (){
            loginState.value = InitialState();
          }, child: Text('Try again')));
    }
  }
       return Scaffold(
           body: LayoutBuilder(
            builder: (context, constraints) {
             return SingleChildScrollView(
               child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                    minWidth: constraints.maxWidth
                  ),
                 child: IntrinsicHeight(
                   child: child ?? Column(
                     children: [
                       TodoAppLogo(),
                       Padding(padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                         child: Column(
                           children: [
                             Form(key: loginKey, child: Column(
                               children: [
                                 AppFormField(label: 'E-mail',controller: emailEC, focusNode: mailfocus, validator: Validatorless.multiple([Validatorless.email('O e-mail introduzido é inválido.'),Validatorless.required('Este campo é obrigatório')]), ),
                                 SizedBox(height: 25,),
                                 AppFormField(label: 'Senha', isObscured: true, controller: passwordEC, validator: Validatorless.multiple([Validatorless.required('Este campo é obrigatório'),Validatorless.min(6, 'A sua senha deve ter no mínimo 6 caracteres.')]),),
                                 SizedBox(height: 20,),
                                 SizedBox(
                                   width: MediaQuery.of(context).size.width*0.7,
                                   child: ElevatedButton(style: btnStyle(context),
                                     onPressed: () async{
                                      loginKey.currentState?.validate();
                                      await loginState.loginUser(emailEC.text, passwordEC.text);
                                      if(mounted && loginState.value is ErrorState){
                                        final error = loginState.value as ErrorState;
                                        Messages.of(context).showError(error.message);
                                      }
                                      if(mounted && loginState.value is SuccessState){
                                        Loader.hide();
                                        Navigator.of(context).pop();
                                      }
                                     }, 
                                     child: Text('Login')
                                     ),
                                 ),
                                 Row(
                                   mainAxisAlignment: MainAxisAlignment.start,
                                   children: [TextButton(onPressed: () async{
                                    if(emailEC.text.isEmpty){
                                      mailfocus.requestFocus();
                                      Messages.of(context).showInfo('Digite o seu e-mail');
                                    }else{
                                      await loginState.recuperarSenha(emailEC.text);
                                      if (mounted && loginState.value is ErrorState){
                                        Messages.of(context).showError((loginState.value as ErrorState).message);
                                      }else if(mounted && loginState.value is SuccessState){
                                        Loader.hide();
                                        Messages.of(context).showError('Foi enviado um e-mail de reset de senha para: ${emailEC.text}');
                                      }
                                    }
                                   }, 
                                       child: Text('Esqueceu sua senha?')
                                       ),
                                   ],
                                 ),
                                 SizedBox(height: 30,)
                               ],
                             )),
                           ],
                         ),
                       ),
                       Expanded(child: Container(
                         decoration: BoxDecoration(
                           color: Color(0xffF0F3F7),
                           border: Border(
                             top: BorderSide(
                               width: 2,
                               color: Colors.grey.withAlpha(50)
                             )
                           )
                         ),
                         child: Padding(
                           padding: const EdgeInsets.only(top: 50),
                           child: Column(
                             children: [
                               SignInButton(
                                 Buttons.Google, 
                                 text: 'Use sua conta Google',
                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                 onPressed: () async{
                                    await loginState.googleLogin();
                                    if (mounted && loginState.value is ErrorState){
                                        Messages.of(context).showError((loginState.value as ErrorState).message);
                                      }else if(mounted && loginState.value is SuccessState){
                                        Loader.hide();
                                        Messages.of(context).showSuccess('Login feito com sucesso: ${(loginState.value as SuccessState).user?.displayName?.split(' ')[0]}');
                                      }
                                 }),
                                 SizedBox(height: 10,),
                                 Row(
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                     Text('Não tem conta?'),
                                     TextButton(
                                       onPressed: (){
                                        Navigator.of(context).pushNamed("/register");
                                       }, 
                                       child: Text('Cadastre-se'))
                                   ],
                                 )
                             ],
                           ),
                         ),
                       ))
                     ],
                   ),
                 ),
               ),
             );
             },
           ),
       );
  }
}