import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/sessions/data/session_repository.dart';
import 'features/sessions/ui/sessions_screen.dart';
import 'features/sessions/viewmodels/session_viewmodel.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SessionViewModel(repository: SessionRepository()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Feature-First Demo',
      debugShowCheckedModeBanner: false,
      home: SessionsScreen(),
    );
  }
}