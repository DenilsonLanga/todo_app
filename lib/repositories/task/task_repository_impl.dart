
import 'package:doto_app/core/database/sqlite_connection_factory.dart';
import 'package:doto_app/models/tasks_model.dart';
import 'package:doto_app/repositories/task/task_repository.dart';
import 'package:sqflite/sqflite.dart';

class TaskRepositoryImpl implements TaskRepository {
  final SqliteConnectionFactory _sqliteConnectionFactory;

  TaskRepositoryImpl({required SqliteConnectionFactory sqliteConnectionFactory}) : _sqliteConnectionFactory = sqliteConnectionFactory;
  @override
  Future<void> saveTask(DateTime date, String discription) async {
    Database db = await _sqliteConnectionFactory.openConnection();
    await db.insert('todo', {
      'id': null,
      'descricao': discription,
      'data_hora': date.toIso8601String(),
      'finalizado': 0
    });
  }

  @override
  Future<List<TasksModel>> findByPeriod(DateTime startDate, DateTime endDate) async{
   final startFilterDate = DateTime(startDate.year, startDate.month, startDate.day, 0,0,0);
   final endFilterDate = DateTime(endDate.year, endDate.month, endDate.day, 23,59,59);

   Database conn = await _sqliteConnectionFactory.openConnection();
   final tasks = await conn.rawQuery('''
      SELECT * FROM todo WHERE data_hora BETWEEN ? AND ?
      ORDER BY data_hora
''',[startFilterDate.toIso8601String(), endFilterDate.toIso8601String()]);

  return tasks.map((task) => TasksModel.fromDB(task)).toList();
  }
  
  @override
  Future<void> finishTask(int idTask, int isFinished) async {
    Database db = await _sqliteConnectionFactory.openConnection();
    await db.rawUpdate('''
        UPDATE todo SET finalizado = ? WHERE id = ? 
''', [isFinished,idTask]);
  }
  
  @override
  Future<void> deleteTask(int? id) async{
    Database db = await _sqliteConnectionFactory.openConnection();
    await db.rawDelete('''
          DELETE FROM todo WHERE id = ?
''', [id]);
  }

  Future<void> editTask(int? id) async{
    
  }
  
}