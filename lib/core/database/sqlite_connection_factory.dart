
import 'package:doto_app/core/database/sqlite_migration_factory.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:synchronized/synchronized.dart';
class SqliteConnectionFactory {

  static const _VERSION = 1;
  static const _DATABASE_NAME = 'TODO_LIST_APP';
  static SqliteConnectionFactory? _instance;

  static Database? _db;
  final _lock = Lock();

  SqliteConnectionFactory._();


  factory SqliteConnectionFactory(){
    _instance ??= SqliteConnectionFactory._();
    return _instance!;
  }

  Future<Database> openConnection() async{
    final databasePath = await getDatabasesPath();
    final finalDatabasePath = join(databasePath,_DATABASE_NAME);

    if(_db == null) {
      await _lock.synchronized(() async{
          _db ??= await openDatabase(
          finalDatabasePath,
          version: _VERSION,
          onConfigure: _onConfigure,
          onCreate: _onCreate,
          onUpgrade: _onUpgrade,
          onDowngrade: _onDowngrade
        );
      },);
    }
    return _db!;
  }

  void closeConnection(){
    _db?.close();
    _db = null;
  }


  Future<void> _onConfigure(Database db) async{ await db.execute('PRAGMA foreign_keys = ON');}
  
  Future<void> _onCreate(Database db, int version) async{
    final batch = db.batch();
    final migrations = SqliteMigrationFactory().getCreatedMigrations();

    for(var migration in migrations){
      migration.create(batch);
    }
    await batch.commit();
  }


  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async{
    final batch = db.batch();
    final migrations = SqliteMigrationFactory().getUpgradedMigrations(oldVersion);

    for (var migration in migrations){
      migration.upgrade(batch);
    }
  await batch.commit();
  }
  Future<void> _onDowngrade(Database db, int oldVersion, int newVersion) async{}
}