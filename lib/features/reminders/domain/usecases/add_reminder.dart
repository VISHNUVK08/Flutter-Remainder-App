import 'package:fluter_two/core/usecases/usecase.dart';
import 'package:fluter_two/features/reminders/domain/entities/reminder.dart';
import 'package:fluter_two/features/reminders/domain/repositories/reminder_repository.dart';
import 'package:equatable/equatable.dart';

class AddReminder implements UseCase<void, AddReminderParams> {
  final ReminderRepository repository;

  AddReminder(this.repository);

  @override
  Future<void> call(AddReminderParams params) async {
    return await repository.addReminder(params.reminder);
  }
}

class AddReminderParams extends Equatable {
  final Reminder reminder;

  const AddReminderParams({required this.reminder});

  @override
  List<Object> get props => [reminder];
}
