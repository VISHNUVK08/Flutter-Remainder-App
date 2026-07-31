import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:path/path.dart';
import 'package:fluter_two/features/reminders/data/models/reminder_model.dart';
import 'package:fluter_two/core/error/failures.dart';

abstract class ReminderLocalDataSource {
  Future<List<ReminderModel>> getReminders();
  Future<void> addReminder(ReminderModel reminder);
  Future<void> deleteReminder(String id);
  Future<void> updateReminder(ReminderModel reminder);
}

class ReminderLocalDataSourceImpl implements ReminderLocalDataSource {
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('reminders.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    if (kIsWeb) {
      // Use web implementation for sqflite
      databaseFactory = databaseFactoryFfiWeb;
      final path = filePath;
      return await databaseFactory.openDatabase(
        path,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: _createDB,
        ),
      );
    } else {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, filePath);

      return await openDatabase(
        path,
        version: 1,
        onCreate: _createDB,
      );
    }
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE reminders (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        time TEXT NOT NULL,
        isCompleted INTEGER NOT NULL
      )
    ''');
  }

  @override
  Future<List<ReminderModel>> getReminders() async {
    try {
      final db = await database;
      final result = await db.query('reminders', orderBy: 'time ASC');
      return result.map((json) => ReminderModel.fromJson(json)).toList();
    } catch (e) {
      throw const DatabaseFailure('Failed to fetch reminders');
    }
  }

  @override
  Future<void> addReminder(ReminderModel reminder) async {
    try {
      final db = await database;
      await db.insert(
        'reminders',
        reminder.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw const DatabaseFailure('Failed to add reminder');
    }
  }

  @override
  Future<void> deleteReminder(String id) async {
    try {
      final db = await database;
      await db.delete(
        'reminders',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw const DatabaseFailure('Failed to delete reminder');
    }
  }

  @override
  Future<void> updateReminder(ReminderModel reminder) async {
    try {
      final db = await database;
      await db.update(
        'reminders',
        reminder.toJson(),
        where: 'id = ?',
        whereArgs: [reminder.id],
      );
    } catch (e) {
      throw const DatabaseFailure('Failed to update reminder');
    }
  }
}
