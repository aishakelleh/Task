// import 'package:date_picker_timeline/date_picker_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax_flutter/iconsax_flutter.dart';
// import 'package:todoapp/features/task/model/task_model/task_model.dart'; // تأكد من المسار
// import 'package:todoapp/features/task/presentation/cubit/task/task_cubit.dart'; // استيراد TaskCubit
// import 'package:todoapp/features/task/presentation/cubit/task/task_state.dart'; // استيراد TaskState
//
// import '../../../../core/theme/app_colors.dart';
// import '../cubit/date_time/date_time_cubit.dart';
// import '../cubit/date_time/date_time_state.dart';
// import '../widgets/buildfilterbutton.dart';
// import '../widgets/task_card.dart';
//
// class CalenderPage extends StatefulWidget {
//   const CalenderPage({super.key});
//
//   @override
//   State<CalenderPage> createState() => _CalenderPageState();
// }
//
// class _CalenderPageState extends State<CalenderPage> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<TaskCubit>().getTasks();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator(
//       onRefresh: () async => await context.read<TaskCubit>().getTasks(),
//       child: Column(
//         children: [
//           Expanded(
//             flex: 1 ,
//             child: SizedBox(
//               height: 70.h,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       flex: 9,
//                       child: Text(
//                         textAlign: TextAlign.center,
//                         'Today Tasks',
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     Expanded(flex: 1, child: Icon(Iconsax.notification))
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           Expanded(flex: 2,
//             child: BlocBuilder<DateTimeCubit, DateTimeState>(
//               builder: (context, state) {
//                 return SizedBox(
//                   height: 100.h,
//                   child: DatePicker(
//                     DateTime.now(),
//                     initialSelectedDate: context
//                         .read<DateTimeCubit>()
//                         .state
//                         .initialSelectedDate,
//                     selectionColor: AppColors.secondaryColor,
//                     onDateChange: (date) {
//                       context.read<DateTimeCubit>().selectCalender(date);
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           Expanded(flex: 1,
//             child: BlocBuilder<TaskCubit, TaskState>(
//               builder: (context, state) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 16.0),
//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         buildFilterButton(
//                             context: context,
//                             state: state,
//                             filterType: FilterType.all,
//                             text: 'All'),
//                         buildFilterButton(
//                             context: context,
//                             state: state,
//                             filterType: FilterType.toDo,
//                             text: 'toDo'),
//                         buildFilterButton(
//                             context: context,
//                             state: state,
//                             filterType: FilterType.inProgress,
//                             text: 'in Progress'),
//                         buildFilterButton(
//                             context: context,
//                             state: state,
//                             filterType: FilterType.done,
//                             text: 'done'),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Expanded(flex: 6,
//             child: BlocBuilder<TaskCubit, TaskState>(
//               buildWhen: (previous, current) =>
//                   previous.filteredTasks != current.filteredTasks ||
//                   previous.taskStatus != current.taskStatus,
//               builder: (context, state) {
//                 if (state.taskStatus == TaskStatus.loading &&
//                     state.tasks.isEmpty) {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//                 if (state.taskStatus == TaskStatus.failure) {
//                   return Center(child: Text('Error: ${state.errorMassage}'));
//                 }
//                 if (state.filteredTasks.isEmpty) {
//                   return const Center(child: Text('No tasks available.'));
//                 }
//                 return ListView.builder(
//                   itemCount: state.tasks.length,
//                   itemBuilder: (context, index) {
//                     final TaskModel task = state.tasks[index];
//                     return TaskCard(task: task);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:todoapp/features/task/model/task_model/task_model.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_cubit.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_state.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/date_time/date_time_cubit.dart';
import '../cubit/date_time/date_time_state.dart';
import '../widgets/buildfilterbutton.dart';
import '../widgets/task_card.dart';

class CalenderPage extends StatefulWidget {
  const CalenderPage({super.key});

  @override
  State<CalenderPage> createState() => _CalenderPageState();
}

class _CalenderPageState extends State<CalenderPage> {
  @override
  void initState() {
    super.initState();
    context.read<TaskCubit>().getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => await context.read<TaskCubit>().getTasks(),
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: SizedBox(
              height: 70.h,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 9,
                      child: Text(
                        textAlign: TextAlign.center,
                        'Today Tasks',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Expanded(flex: 1, child: Icon(Iconsax.notification))
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: BlocBuilder<DateTimeCubit, DateTimeState>(
              builder: (context, state) {
                return SizedBox(
                  height: 100.h,
                  child: DatePicker(
                    DateTime.now(),
                    initialSelectedDate:
                        context.read<DateTimeCubit>().state.initialSelectedDate,
                    selectionColor: AppColors.secondaryColor,
                    onDateChange: (date) {
                      context.read<DateTimeCubit>().selectCalender(date);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: BlocBuilder<TaskCubit, TaskState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildFilterButton(
                            context: context,
                            state: state,
                            filterType: FilterType.all,
                            text: 'All'),
                        buildFilterButton(
                            context: context,
                            state: state,
                            filterType: FilterType.toDo,
                            text: 'toDo'),
                        buildFilterButton(
                            context: context,
                            state: state,
                            filterType: FilterType.inProgress,
                            text: 'in Progress'),
                        buildFilterButton(
                            context: context,
                            state: state,
                            filterType: FilterType.done,
                            text: 'done'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            flex: 6,
            child: BlocBuilder<TaskCubit, TaskState>(
              buildWhen: (previous, current) =>
                  previous.filteredTasks != current.filteredTasks ||
                  previous.taskStatus != current.taskStatus,
              builder: (context, state) {
                if (state.taskStatus == TaskStatus.loading &&
                    state.tasks.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.taskStatus == TaskStatus.failure) {
                  return Center(child: Text('Error: ${state.errorMassage}'));
                }
                if (state.filteredTasks.isEmpty) {
                  return const Center(child: Text('No tasks available.'));
                }
                return ListView.builder(
                  itemCount: state.filteredTasks.length,
                  itemBuilder: (context, index) {
                    final TaskModel task = state.filteredTasks[index];
                    return TaskCard(task: task);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
