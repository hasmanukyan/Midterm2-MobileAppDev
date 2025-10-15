import 'package:equatable/equatable.dart';
import '../models/homework.dart';

abstract class HomeworkState extends Equatable {
  const HomeworkState();

  @override
  List<Object> get props => [];
}

class HomeworkLoading extends HomeworkState {}

class HomeworkLoaded extends HomeworkState {
  final List<Homework> homeworks;

  const HomeworkLoaded({this.homeworks = const []});

  @override
  List<Object> get props => [homeworks];
}

class HomeworkError extends HomeworkState {}