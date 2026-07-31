import 'package:equatable/equatable.dart';
import 'package:fluter_two/features/reminders/domain/entities/reminder.dart';

abstract class ReminderEvent extends Equatable {
  const ReminderEvent();

  @override
  List<Object> get props => [];
}

class LoadRemindersEvent extends ReminderEvent {}

class AddReminderEvent extends ReminderEvent {
  final Reminder reminder;
  const AddReminderEvent(this.reminder);

  @override
  List<Object> get props => [reminder];
}

class DeleteReminderEvent extends ReminderEvent {
  final String id;
  const DeleteReminderEvent(this.id);

  @override
  List<Object> get props => [id];
}

class UpdateReminderEvent extends ReminderEvent {
  final Reminder reminder;
  const UpdateReminderEvent(this.reminder);

  @override
  List<Object> get props => [reminder];
}
