import 'package:doto_app/core/errors/auth_exception.dart';
import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:flutter/material.dart';

class RegisterController extends ValueNotifier<RegisterLoginStates> {
  final UserService _userService;

  RegisterController({required userService})
  : _userService = userService, super(InitialState());

signUser(email, password) async{

value = LoadingState();
//await Future.delayed(Duration(milliseconds: 500));

try {
  await _userService.register(email, password);
  value = SuccessState();

} on AuthException catch (e) {
await Future.delayed(Duration(milliseconds: 1500));
  value = ErrorState(e.message);
}

 } 
  
}