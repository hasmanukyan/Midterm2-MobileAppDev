import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/homework_bloc.dart';
import '../bloc/homework_event.dart';
import '../bloc/homework_state.dart';
import '../models/homework.dart';
import 'package:go_router/go_router.dart';

class HomeworkListPage extends StatelessWidget {
  const HomeworkListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homework Tracker 📚'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<HomeworkBloc, HomeworkState>(
        builder: (context, state) {
          if (state is HomeworkLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is HomeworkLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: state.homeworks.length,
              itemBuilder: (context, index) {
                final homework = state.homeworks[index];
                return _HomeworkCard(
                  homework: homework,
                  onToggle: () {
                    context.read<HomeworkBloc>().add(ToggleCompletion(homework.id));
                  },
                );
              },
            );
          }
          if (state is HomeworkError) {
            return const Center(child: Text('Failed to load homeworks.'));
          }
          return const Center(child: Text('Welcome to Homework Tracker.'));
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.go('/add');
        },
        label: const Text('Add Task'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
    );
  }
}

class _HomeworkCard extends StatelessWidget {
  final Homework homework;
  final VoidCallback onToggle;

  const _HomeworkCard({required this.homework, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');
    final isOverdue = homework.dueDate.isBefore(DateTime.now()) && !homework.isCompleted;

    return Card(
      elevation: homework.isCompleted ? 0.5 : 3,
      color: homework.isCompleted ? Colors.green.shade50 : Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: IconButton(
          icon: Icon(
            homework.isCompleted ? Icons.check_circle : Icons.circle_outlined,
            color: homework.isCompleted ? Colors.green : Colors.grey,
          ),
          onPressed: onToggle,
        ),
        title: Text(
          homework.title,
          style: TextStyle(
            decoration: homework.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Subject: ${homework.subject}', style: const TextStyle(fontSize: 14)),
            Text(
              'Due: ${dateFormat.format(homework.dueDate)}',
              style: TextStyle(
                fontSize: 12,
                color: isOverdue ? Colors.red : Colors.grey.shade700,
                fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
        trailing: homework.isCompleted
            ? const Icon(Icons.done_all, color: Colors.green)
            : (isOverdue ? const Icon(Icons.warning, color: Colors.red) : null),
        onTap: onToggle,
      ),
    );
  }
}