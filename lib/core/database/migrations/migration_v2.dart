
import 'package:doto_app/core/database/migrations/migration.dart';
import 'package:sqflite/sqflite.dart';

class MigrationV2 implements Migration {
  @override
  void create(Batch batch) {
   batch.execute('''
      create table teste (
        id Integer
      )
''');
  }

  @override
  void upgrade(Batch batch) {
    batch.execute('''
      create table teste (
        id Integer
      )
''');
  }
  
}