import 'package:fluter_two/core/usecases/usecase.dart';
import 'package:fluter_two/features/reminders/domain/repositories/reminder_repository.dart';
import 'package:equatable/equatable.dart';

class DeleteReminder implements UseCase<void, DeleteReminderParams> {
  final ReminderRepository repository;

  DeleteReminder(this.repository);

  @override
  Future<void> call(DeleteReminderParams params) async {
    return await repository.deleteReminder(params.id);
  }
}

class DeleteReminderParams extends Equatable {
  final String id;

  const DeleteReminderParams({required this.id});

  @override
  List<Object> get props => [id];
}
