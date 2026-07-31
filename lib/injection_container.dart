import 'package:get_it/get_it.dart';
import 'package:fluter_two/features/reminders/data/datasources/reminder_local_data_source.dart';
import 'package:fluter_two/features/reminders/data/repositories/reminder_repository_impl.dart';
import 'package:fluter_two/features/reminders/domain/repositories/reminder_repository.dart';
import 'package:fluter_two/features/reminders/domain/usecases/add_reminder.dart';
import 'package:fluter_two/features/reminders/domain/usecases/delete_reminder.dart';
import 'package:fluter_two/features/reminders/domain/usecases/get_reminders.dart';
import 'package:fluter_two/features/reminders/domain/usecases/update_reminder.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_bloc.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> init() async {
  // Features - Reminders
  // Bloc
  sl.registerFactory(
    () => ReminderBloc(
      getReminders: sl(),
      addReminder: sl(),
      deleteReminder: sl(),
      updateReminder: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetReminders(sl()));
  sl.registerLazySingleton(() => AddReminder(sl()));
  sl.registerLazySingleton(() => DeleteReminder(sl()));
  sl.registerLazySingleton(() => UpdateReminder(sl()));

  // Repository
  sl.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ReminderLocalDataSource>(
    () => ReminderLocalDataSourceImpl(),
  );
}
