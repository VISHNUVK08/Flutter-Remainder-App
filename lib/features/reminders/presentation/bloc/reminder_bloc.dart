import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluter_two/core/usecases/usecase.dart';
import 'package:fluter_two/features/reminders/domain/usecases/add_reminder.dart';
import 'package:fluter_two/features/reminders/domain/usecases/delete_reminder.dart';
import 'package:fluter_two/features/reminders/domain/usecases/get_reminders.dart';
import 'package:fluter_two/features/reminders/domain/usecases/update_reminder.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_event.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_state.dart';

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  final GetReminders getReminders;
  final AddReminder addReminder;
  final DeleteReminder deleteReminder;
  final UpdateReminder updateReminder;

  ReminderBloc({
    required this.getReminders,
    required this.addReminder,
    required this.deleteReminder,
    required this.updateReminder,
  }) : super(ReminderInitial()) {
    on<LoadRemindersEvent>(_onLoadReminders);
    on<AddReminderEvent>(_onAddReminder);
    on<DeleteReminderEvent>(_onDeleteReminder);
    on<UpdateReminderEvent>(_onUpdateReminder);
  }

  Future<void> _onLoadReminders(LoadRemindersEvent event, Emitter<ReminderState> emit) async {
    emit(ReminderLoading());
    try {
      final reminders = await getReminders(NoParams());
      emit(ReminderLoaded(reminders: reminders));
    } catch (e) {
      emit(const ReminderError(message: 'Failed to load reminders'));
    }
  }

  Future<void> _onAddReminder(AddReminderEvent event, Emitter<ReminderState> emit) async {
    try {
      await addReminder(AddReminderParams(reminder: event.reminder));
      add(LoadRemindersEvent());
    } catch (e) {
      emit(const ReminderError(message: 'Failed to add reminder'));
    }
  }

  Future<void> _onDeleteReminder(DeleteReminderEvent event, Emitter<ReminderState> emit) async {
    try {
      await deleteReminder(DeleteReminderParams(id: event.id));
      add(LoadRemindersEvent());
    } catch (e) {
      emit(const ReminderError(message: 'Failed to delete reminder'));
    }
  }

  Future<void> _onUpdateReminder(UpdateReminderEvent event, Emitter<ReminderState> emit) async {
    try {
      await updateReminder(UpdateReminderParams(reminder: event.reminder));
      add(LoadRemindersEvent());
    } catch (e) {
      emit(const ReminderError(message: 'Failed to update reminder'));
    }
  }
}
