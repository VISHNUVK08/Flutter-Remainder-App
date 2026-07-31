import 'package:fluter_two/core/usecases/usecase.dart';
import 'package:fluter_two/features/reminders/domain/entities/reminder.dart';
import 'package:fluter_two/features/reminders/domain/repositories/reminder_repository.dart';
import 'package:equatable/equatable.dart';

class UpdateReminder implements UseCase<void, UpdateReminderParams> {
  final ReminderRepository repository;

  UpdateReminder(this.repository);

  @override
  Future<void> call(UpdateReminderParams params) async {
    return await repository.updateReminder(params.reminder);
  }
}

class UpdateReminderParams extends Equatable {
  final Reminder reminder;

  const UpdateReminderParams({required this.reminder});

  @override
  List<Object> get props => [reminder];
}
