
import 'package:doto_app/models/tasks_model.dart';
import 'package:doto_app/models/week_tasks_model.dart';
import 'package:doto_app/repositories/task/task_repository.dart';
import 'package:doto_app/services/task/task_service.dart';

class TaskServiceImpl implements TaskService{
  final TaskRepository _taskRepository;

  TaskServiceImpl({required TaskRepository taskRepository}) : _taskRepository = taskRepository;
  @override
  Future<void> saveTask(DateTime date, String discription) => _taskRepository.saveTask(date, discription);

  @override
  Future<List<TasksModel>> getTodayTasks() async => await _taskRepository.findByPeriod(DateTime.now(), DateTime.now());

  @override
  Future<List<TasksModel>> getTomorrowTasks() async{
    final tomorrowDate = DateTime.now().add(Duration(days: 1));
     return await _taskRepository.findByPeriod(tomorrowDate, tomorrowDate);
  }

  @override
  Future<WeekTasksModel> getWeekTasks() async{
    final today = DateTime.now();
    var startFilterDate = DateTime(today.year, today.month, today.day, 0,0,0);
    DateTime endFilterDate;

    if(startFilterDate.weekday != DateTime.monday){
      startFilterDate = startFilterDate.subtract(Duration(days: startFilterDate.weekday - 1));
    }

    endFilterDate = startFilterDate.add(Duration(days: 7));

    List<TasksModel> tasks = await _taskRepository.findByPeriod(startFilterDate, endFilterDate);

    return WeekTasksModel(startDate: startFilterDate, endDate: endFilterDate, tasks: tasks);
  }
  
  @override
  Future<void> updateTasks(int idTask, int isFinished) async => await _taskRepository.finishTask(idTask, isFinished);
  
  @override
  Future<void> deleteTask(int? id) async => await _taskRepository.deleteTask(id);
  
}