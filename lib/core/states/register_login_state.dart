// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';

abstract class RegisterLoginStates {}


class InitialState extends RegisterLoginStates{}


class LoadingState extends RegisterLoginStates {}


class SuccessState extends RegisterLoginStates {
User? user;
  SuccessState({
    this.user,
  });
}

class ErrorState extends RegisterLoginStates{
final String message;

  ErrorState(this.message);
}