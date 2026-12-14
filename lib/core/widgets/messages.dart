
import 'package:doto_app/core/ui/app_theme_config.dart';
import 'package:flutter/material.dart';

class Messages {
  final BuildContext context;

  Messages._(this.context);
  
  factory Messages.of(BuildContext context){
    return Messages._(context);
  }

  void showError(String message) => showMessage(message, Colors.red);
  void showInfo(String message) => showMessage(message, context.primary);
  void showSuccess(String message) => showMessage(message, Colors.green);

  void showMessage(String message, Color color){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: color,));
  }
}