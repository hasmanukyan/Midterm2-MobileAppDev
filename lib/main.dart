import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'bloc/homework_bloc.dart';
import 'bloc/homework_event.dart';
import 'pages/homework_list_page.dart';
import 'pages/add_homework_page.dart';

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeworkListPage();
      },
      routes: [
        GoRoute(
          path: 'add',
          builder: (BuildContext context, GoRouterState state) {
            return const AddHomeworkPage();
          },
        ),
      ],
    ),
  ],
  initialLocation: '/',
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const HomeworkTrackerApp());
}

class HomeworkTrackerApp extends StatelessWidget {
  const HomeworkTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeworkBloc()..add(LoadHomeworks()),
      child: MaterialApp.router(
        title: 'Homework Tracker',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        routerConfig: _router,
      ),
    );
  }
}