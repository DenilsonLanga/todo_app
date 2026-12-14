import 'package:doto_app/core/navigator/todo_list_navigator.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  final FirebaseAuth _firebaseAuth;
  final UserService _userService;

  AuthController({required FirebaseAuth firebaseAuth, 
  required UserService userService
  }) : _firebaseAuth = firebaseAuth, 
      _userService = userService;


  Future<void> logout() async => await _userService.logout();
  User? get user => _firebaseAuth.currentUser;

  Future<void> loadListeners() async {
    _firebaseAuth.userChanges().listen((_) => notifyListeners(),);
    _firebaseAuth.idTokenChanges().listen((user) async{
      if(user == null){
        TodoListNavigator.to?.pushNamedAndRemoveUntil('/login', (route)=> false);
      }else{
        TodoListNavigator.to?.pushNamedAndRemoveUntil('/home', (route)=> false);
      }
    },);
  }
}