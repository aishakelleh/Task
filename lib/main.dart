import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/features/task/presentation/pages/homepage.dart';
import 'package:todoapp/features/task/presentation/pages/intro.dart';

import 'features/task/presentation/cubit/manager/manager_cubit.dart';

void main() {
  runApp(const ToDoApp());
}

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      child: BlocProvider(
        create: (context) => ManagerCubit(),
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Intro(),
        ),
      ),

    );
  }
}

