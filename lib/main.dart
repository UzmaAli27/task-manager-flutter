import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'models/task_model.dart';
import 'providers/task_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  await Hive.openBox<Task>('taskBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
        child: MaterialApp(
          debugShowCheckedModeBanner:false,
          theme:ThemeData(
            primaryColor:Colors.indigo,
            colorScheme:ColorScheme.fromSeed(seedColor:Colors.indigo),
            appBarTheme:const AppBarTheme(
              backgroundColor:Colors.indigo,
              foregroundColor:Colors.white,
              centerTitle:true,
            ),
            floatingActionButtonTheme:const FloatingActionButtonThemeData(
              backgroundColor:Colors.indigo,
            ),
            inputDecorationTheme:InputDecorationTheme(
              border:OutlineInputBorder(
                borderRadius:BorderRadius.circular(12),
              ),
            ),
          ),
          home:const HomeScreen(),
        )
    );
  }
}