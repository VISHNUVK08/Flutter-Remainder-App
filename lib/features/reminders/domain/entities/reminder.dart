import 'package:equatable/equatable.dart';

class Reminder extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime time;
  final bool isCompleted;

  const Reminder({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    this.isCompleted = false,
  });

  @override
  List<Object?> get props => [id, title, description, time, isCompleted];
}
