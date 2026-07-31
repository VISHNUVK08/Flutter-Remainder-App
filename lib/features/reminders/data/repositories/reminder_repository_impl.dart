import 'package:fluter_two/features/reminders/data/datasources/reminder_local_data_source.dart';
import 'package:fluter_two/features/reminders/data/models/reminder_model.dart';
import 'package:fluter_two/features/reminders/domain/entities/reminder.dart';
import 'package:fluter_two/features/reminders/domain/repositories/reminder_repository.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderLocalDataSource localDataSource;

  ReminderRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Reminder>> getReminders() async {
    return await localDataSource.getReminders();
  }

  @override
  Future<void> addReminder(Reminder reminder) async {
    final model = ReminderModel.fromEntity(reminder);
    await localDataSource.addReminder(model);
  }

  @override
  Future<void> deleteReminder(String id) async {
    await localDataSource.deleteReminder(id);
  }

  @override
  Future<void> updateReminder(Reminder reminder) async {
    final model = ReminderModel.fromEntity(reminder);
    await localDataSource.updateReminder(model);
  }
}
