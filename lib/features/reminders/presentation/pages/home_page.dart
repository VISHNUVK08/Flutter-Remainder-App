import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fluter_two/core/theme/app_theme.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_bloc.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_event.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_state.dart';
import 'package:fluter_two/features/reminders/presentation/pages/add_reminder_page.dart';
import 'package:fluter_two/features/reminders/presentation/widgets/reminder_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ReminderBloc>().add(LoadRemindersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello,',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ).animate().fade(duration: 400.ms).slideY(begin: -0.2),
                  const SizedBox(height: 8),
                  Text(
                    'Your Reminders',
                    style: Theme.of(context).textTheme.displayLarge,
                  ).animate().fade(duration: 400.ms, delay: 100.ms).slideY(begin: -0.2),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<ReminderBloc, ReminderState>(
                builder: (context, state) {
                  if (state is ReminderLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ReminderLoaded) {
                    if (state.reminders.isEmpty) {
                      return _buildEmptyState(context);
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: state.reminders.length,
                      itemBuilder: (context, index) {
                        return ReminderCard(
                          reminder: state.reminders[index],
                        ).animate().fade(
                          duration: 300.ms,
                          delay: Duration(milliseconds: 50 * index),
                        ).slideX(begin: 0.1);
                      },
                    );
                  } else if (state is ReminderError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddReminderPage()),
          );
        },
        label: const Text('Add Task'),
        icon: const Icon(Icons.add),
      ).animate().scale(delay: 500.ms),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt,
            size: 80,
            color: Colors.grey.shade300,
          ).animate().scale(delay: 200.ms, duration: 400.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 24),
          Text(
            'All caught up!',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              color: AppTheme.textSecondaryColor,
            ),
          ).animate().fade(delay: 400.ms),
          const SizedBox(height: 8),
          Text(
            'Tap the button below to add a reminder',
            style: Theme.of(context).textTheme.bodyMedium,
          ).animate().fade(delay: 500.ms),
        ],
      ),
    );
  }
}
