
import 'package:doto_app/core/errors/auth_exception.dart';
import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginController extends ValueNotifier<RegisterLoginStates> {
  final UserService _userService;

  LoginController({required userService}): 
  _userService = userService, super(InitialState());

  loginUser(email,password) async{

    value = LoadingState();

    try {
      await _userService.login(email, password);
      value = SuccessState();

    } on AuthException catch (e) {
      await Future.delayed(Duration(milliseconds: 500));
      value = ErrorState(e.message);
    }

  }

  recuperarSenha(email) async{
    value = LoadingState();
    try {
    await _userService.recuperarSenha(email);
    value = SuccessState();

    } on AuthException catch (e) {
      await Future.delayed(Duration(milliseconds: 500));
      value = ErrorState(e.message);
    }
  }
  
  googleLogin() async{
    value = LoadingState();
    try {
      User? user = await _userService.googleLogin();
      value = SuccessState(user: user);
    }on AuthException catch (e) {
      value = ErrorState(e.message);
    }
  }
  

}