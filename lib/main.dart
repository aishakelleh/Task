import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/features/task/presentation/pages/homepage.dart';
import 'package:todoapp/features/task/presentation/pages/intro.dart';

import 'core/di/dependecy_injection.dart';
import 'features/task/presentation/cubit/date_time/date_time_cubit.dart';
import 'features/task/presentation/cubit/date_time/date_time_cubit.dart';
import 'features/task/presentation/cubit/manager/manager_cubit.dart';
import 'features/task/presentation/cubit/task/task_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const ToDoApp());
}

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      child: MultiBlocProvider( providers: [
        BlocProvider(
          create: (context) => getIt<TaskCubit>(),
        ),
        BlocProvider(
          create: (context) => DateTimeCubit(),
        ),
        BlocProvider(
          create: (context) => ManagerCubit(),
        ),

      ],
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Intro(),
        ),
      ),

    );
  }
}

