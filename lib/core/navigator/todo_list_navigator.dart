
import 'package:flutter/material.dart';

class TodoListNavigator {
  TodoListNavigator._();

  static final navegatorKey = GlobalKey<NavigatorState>();
  static NavigatorState? get to => navegatorKey.currentState;
}