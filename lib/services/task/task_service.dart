
import 'package:doto_app/models/tasks_model.dart';
import 'package:doto_app/models/week_tasks_model.dart';

abstract class TaskService {
  Future<void> saveTask(DateTime date, String discription);
  Future<List<TasksModel>> getTodayTasks();
  Future<List<TasksModel>> getTomorrowTasks();
  Future<WeekTasksModel> getWeekTasks();
  Future<void> updateTasks(int idTask, int isFinished);
  Future<void> deleteTask(int? id);
}