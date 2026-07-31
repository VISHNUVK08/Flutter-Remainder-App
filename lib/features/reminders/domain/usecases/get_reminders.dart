import 'package:fluter_two/core/usecases/usecase.dart';
import 'package:fluter_two/features/reminders/domain/entities/reminder.dart';
import 'package:fluter_two/features/reminders/domain/repositories/reminder_repository.dart';

class GetReminders implements UseCase<List<Reminder>, NoParams> {
  final ReminderRepository repository;

  GetReminders(this.repository);

  @override
  Future<List<Reminder>> call(NoParams params) async {
    return await repository.getReminders();
  }
}
