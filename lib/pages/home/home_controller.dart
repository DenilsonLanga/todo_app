import 'package:doto_app/core/states/register_login_state.dart';
import 'package:doto_app/models/filter_name_enum.dart';
import 'package:doto_app/models/tasks_model.dart';
import 'package:doto_app/models/total_tasks_model.dart';
import 'package:doto_app/models/week_tasks_model.dart';
import 'package:doto_app/services/task/task_service.dart';
import 'package:flutter/material.dart';

class HomeController extends ValueNotifier<RegisterLoginStates> {
  final TaskService _taskService;
  FilterNameEnum filterNameSelected = FilterNameEnum.today;
  TotalTasksModel? totalTasksToday;
  TotalTasksModel? totalTasksTomorrow;
  TotalTasksModel? totalTasksWeek;
  List<TasksModel> todayTasks = [];
  List<TasksModel> tomorrowTasks = [];
  WeekTasksModel   weekTasks = WeekTasksModel(startDate: DateTime.now(), endDate: DateTime.now(), tasks: []);
  List<TasksModel> allTask = [];
  List<TasksModel> allFilteredTasks = [];
  DateTime? selectedDay;
  DateTime? initialDayOfTheWeek;
  

  HomeController({required TaskService taskService}):
  _taskService = taskService,
  super(InitialState());

  
Future<void> loadTasks() async{
   final allTasks = await Future.wait([
    _taskService.getTodayTasks(),    
    _taskService.getTomorrowTasks(),
    _taskService.getWeekTasks()      
  ]);

  // 2. Atribuição de forma clara
   todayTasks = allTasks[0] as List<TasksModel>;
   tomorrowTasks = allTasks[1] as List<TasksModel>;
   weekTasks = allTasks[2] as WeekTasksModel; 


    totalTasksToday = TotalTasksModel(totalTasks: todayTasks.length, totalFinishedTasks: todayTasks.where((task) => task.finished,).length);
    totalTasksTomorrow = TotalTasksModel(totalTasks: tomorrowTasks.length, totalFinishedTasks: tomorrowTasks.where((task) => task.finished,).length);
    totalTasksWeek = TotalTasksModel(totalTasks: weekTasks.tasks.length, totalFinishedTasks: weekTasks.tasks.where((task) => task.finished,).length);
    notifyListeners();
  }

Future<void> changeFilter(FilterNameEnum newFilter) async{
  filterNameSelected = newFilter;
  notifyListeners();
  List<TasksModel> tasks;
  value = LoadingState();
  switch(newFilter) {
    case FilterNameEnum.today:
      tasks = await _taskService.getTodayTasks();
      break;
    case FilterNameEnum.tomorrow:
      tasks = await _taskService.getTomorrowTasks();
      break;
    case FilterNameEnum.week:
    final weekModel = await _taskService.getWeekTasks();
      tasks = weekModel.tasks;
      initialDayOfTheWeek = weekModel.startDate;
      break;
  }
  allTask = tasks;
  allFilteredTasks = tasks;

  if(filterNameSelected == FilterNameEnum.week){
    if(selectedDay != null){
      filterWeekTasks(selectedDay);
    } else if(initialDayOfTheWeek != null){
      filterWeekTasks(initialDayOfTheWeek);
    }
  }else{selectedDay = null;}

  notifyListeners();
  value = SuccessState();
}

Future<void> updateTasks() async{
  await loadTasks();
  await changeFilter(filterNameSelected);
  notifyListeners();
}

void filterWeekTasks(DateTime? selectedDate) {
  
    selectedDay = selectedDate;
    allFilteredTasks = weekTasks.tasks.where((task) => task.dateTime == selectedDate).toList();

  
  notifyListeners();

  //updateTasks();
}

Future<void> finishTask(int idTask, bool finished) async{
  final isFinished = finished? 1 : 0;
  await _taskService.updateTasks(idTask, isFinished);
  await updateTasks();
  
  notifyListeners();
}

Future<void> deleteTask(int? id) async{
  value = LoadingState();
  try {
  await _taskService.deleteTask(id);
  await updateTasks();
  value = SuccessState();
} on Exception {
  value = ErrorState('Ocorreu um erro');

}
}
}