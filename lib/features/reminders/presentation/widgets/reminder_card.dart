import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:fluter_two/core/theme/app_theme.dart';
import 'package:fluter_two/features/reminders/domain/entities/reminder.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_bloc.dart';
import 'package:fluter_two/features/reminders/presentation/bloc/reminder_event.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;

  const ReminderCard({super.key, required this.reminder});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          // Toggle completion status
          context.read<ReminderBloc>().add(UpdateReminderEvent(
            Reminder(
              id: reminder.id,
              title: reminder.title,
              description: reminder.description,
              time: reminder.time,
              isCompleted: !reminder.isCompleted,
            )
          ));
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: reminder.isCompleted 
                      ? AppTheme.primaryColor 
                      : AppTheme.backgroundColor,
                  border: Border.all(
                    color: reminder.isCompleted ? AppTheme.primaryColor : Colors.grey.shade300,
                    width: 2,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.check,
                    size: 16,
                    color: reminder.isCompleted ? Colors.white : Colors.transparent,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reminder.title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: reminder.isCompleted ? TextDecoration.lineThrough : null,
                        color: reminder.isCompleted ? AppTheme.textSecondaryColor : AppTheme.textPrimaryColor,
                      ),
                    ),
                    if (reminder.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        reminder.description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondaryColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 14, color: AppTheme.primaryColor),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('MMM d, h:mm a').format(reminder.time),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppTheme.errorColor),
                onPressed: () {
                  context.read<ReminderBloc>().add(DeleteReminderEvent(reminder.id));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
