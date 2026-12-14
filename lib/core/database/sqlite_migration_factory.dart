import 'package:doto_app/core/database/migrations/migration.dart';
import 'package:doto_app/core/database/migrations/migration_v1.dart';
import 'package:doto_app/core/database/migrations/migration_v2.dart';

class SqliteMigrationFactory {

  List<Migration> getCreatedMigrations() => [MigrationV1(), MigrationV2()];

  List<Migration> getUpgradedMigrations(int oldVersion) {
    final migrations = <Migration>[];

    if(oldVersion == 1){
      migrations.add(MigrationV2());
    }
    return migrations;
  }

}