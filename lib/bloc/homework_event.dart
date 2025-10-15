import 'package:equatable/equatable.dart';
import '../models/homework.dart';

abstract class HomeworkEvent extends Equatable {
  const HomeworkEvent();

  @override
  List<Object> get props => [];
}

class LoadHomeworks extends HomeworkEvent {}

class AddHomework extends HomeworkEvent {
  final Homework homework;

  const AddHomework(this.homework);

  @override
  List<Object> get props => [homework];
}

class ToggleCompletion extends HomeworkEvent {
  final String id;

  const ToggleCompletion(this.id);

  @override
  List<Object> get props => [id];
}