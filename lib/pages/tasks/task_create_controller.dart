import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/services/task/task_service.dart';
import 'package:flutter/material.dart';

class TaskCreateController extends ValueNotifier<RegisterLoginStates> {
  final TaskService _taskService;
  DateTime? _selectedDate;
  TaskCreateController( {required TaskService taskService}): 
  _taskService = taskService,
  super(InitialState());


  set selectedDate (DateTime? selectedDate){
    _selectedDate = selectedDate;
    notifyListeners();
  }

  DateTime? get selectedDate => _selectedDate;

  Future<void> saveTask(String discription) async{
    value = LoadingState();
    try {
      await _taskService.saveTask(selectedDate!, discription);
      value = SuccessState();
    } catch (e) {
      value = ErrorState('Ocorreu um erro ao tentar gravar a task, tente novamente!');
    }

  }
  

}