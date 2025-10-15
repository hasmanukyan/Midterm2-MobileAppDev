import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'homework_event.dart';
import 'homework_state.dart';
import '../models/homework.dart';

class HomeworkBloc extends Bloc<HomeworkEvent, HomeworkState> {
  HomeworkBloc() : super(HomeworkLoading()) {
    on<LoadHomeworks>(_onLoadHomeworks);
    on<AddHomework>(_onAddHomework);
    on<ToggleCompletion>(_onToggleCompletion);
  }

  final List<Homework> _initialHomeworks = [
    Homework(
      id: const Uuid().v4(),
      subject: 'Mobile App Dev',
      title: 'Midterm 2',
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
  ];

  void _onLoadHomeworks(
      LoadHomeworks event,
      Emitter<HomeworkState> emit,
      ) async {
    await Future.delayed(const Duration(milliseconds: 500));

    _initialHomeworks.sort((a, b) => a.dueDate.compareTo(b.dueDate));

    emit(HomeworkLoaded(homeworks: _initialHomeworks));
  }

  void _onAddHomework(
      AddHomework event,
      Emitter<HomeworkState> emit,
      ) {
    if (state is HomeworkLoaded) {
      final currentState = state as HomeworkLoaded;
      final updatedList = List<Homework>.from(currentState.homeworks)
        ..add(event.homework);

      updatedList.sort((a, b) => a.dueDate.compareTo(b.dueDate));

      emit(HomeworkLoaded(homeworks: updatedList));
    }
  }

  void _onToggleCompletion(
      ToggleCompletion event,
      Emitter<HomeworkState> emit,
      ) {
    if (state is HomeworkLoaded) {
      final currentState = state as HomeworkLoaded;
      final updatedList = currentState.homeworks.map((homework) {
        return homework.id == event.id
            ? homework.copyWith(isCompleted: !homework.isCompleted)
            : homework;
      }).toList();

      emit(HomeworkLoaded(homeworks: updatedList));
    }
  }
}