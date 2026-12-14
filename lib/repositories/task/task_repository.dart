
import 'package:doto_app/models/tasks_model.dart';

abstract class TaskRepository {
  Future<void> saveTask(DateTime date, String discription);
  Future<List<TasksModel>> findByPeriod(DateTime startDate, DateTime endDate);
  Future<void> finishTask(int id, int isFinished);
  Future<void> deleteTask(int? id);
  Future<void> editTask (int? id);
}