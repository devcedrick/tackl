import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/todo_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/todo_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tackl',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const AppInitializer(),
    );
  }
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  TodoProvider? _todoProvider;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Minimum splash screen display time
    await Future.delayed(const Duration(seconds: 3));

    // Initialize provider and load data
    final todoProvider = TodoProvider();
    await todoProvider.loadTasks();

    if (mounted) {
      setState(() {
        _todoProvider = todoProvider;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show splash while loading
    if (_todoProvider == null) {
      return const SplashScreen();
    }

    // Show main app after loading
    return ChangeNotifierProvider.value(
      value: _todoProvider!,
      child: const TodoScreen(title: 'Tackl'),
    );
  }
}