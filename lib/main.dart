import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'Core/Constants/AppConstants.dart';
import 'Core/Theme/AppTheme.dart';

import 'Features/Tasks/Data/Models/TaskModel.dart';
import 'Features/Tasks/Data/DataSources/TaskLocalDataSource.dart';
import 'Features/Tasks/Data/Repositories/TaskRepositoryImpl.dart';

import 'Features/Tasks/Presentation/Bloc/TaskBloc.dart';
import 'Features/Tasks/Presentation/Bloc/TaskEvent.dart';

import 'Features/Tasks/Presentation/Pages/SplashScreen.dart';
import 'Features/Tasks/Presentation/Pages/HomeScreen.dart';  // ✅ IMPORTED
import 'Features/Tasks/Presentation/Pages/AddEditTaskScreen.dart';
import 'Features/Tasks/Presentation/Pages/TaskDetailScreen.dart';

import 'Features/Tasks/Domain/Entities/Task.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
  FlutterNativeSplash.remove();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskBloc(
        TaskRepositoryImpl(TaskLocalDataSource()),
      )..add(const LoadTasksEvent()),

      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,

        // Start with splash screen
        home: const SplashScreen(),

        routes: {
          AppConstants.addTaskRoute: (context) => const AddEditTaskScreen(),
        },

        onGenerateRoute: (settings) {
          if (settings.name == AppConstants.detailRoute) {
            final task = settings.arguments as Task;
            return MaterialPageRoute(
              builder: (context) => TaskDetailScreen(task: task),
            );
          }
          return null;
        },
      ),
    );
  }
}
