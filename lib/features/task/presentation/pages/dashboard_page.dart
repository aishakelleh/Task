import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../model/task_model/task_model.dart';
import '../cubit/task/task_cubit.dart';
import '../cubit/task/task_state.dart';
import '../widgets/custom_list_tile.dart';
import '../widgets/horizontal_list.dart';
import '../widgets/icon_task_by_group.dart';
import '../widgets/main_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<TaskCubit>().getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: BlocBuilder<TaskCubit, TaskState>(
  builder: (context, state) {
    final List<TaskModel>allTask=state.tasks;
    final totalCompleteTask=allTask.where((task) =>task.type=='done').length;
    final allPercentTask=allTask.isEmpty?0.0:
        totalCompleteTask/allTask.length;
    return RefreshIndicator(
        onRefresh: () => context.read<TaskCubit>().getTasks(),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 20.h, bottom: 20.h),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.r)),
                height: 90.h,
                child: Padding(
                  padding: EdgeInsets.only(left: 12.w),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 25.r,
                        child: ClipOval(
                          child: Image.asset(
                            'assets/image/OIP.jpeg',
                            fit: BoxFit.cover,
                            width: 50.w,
                            height: 50.h,
                          ),
                        ),
                      ),SizedBox(width: 10.w),
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Hello!'),
                            Text(
                              'Livia Vaccaro',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16.sp),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 0,
                        child: Icon(
                          Icons.notifications,
                          color: Color(0xff212622),
                          size: 25.sp,
                        ),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                    ],
                  ),
                ),
              ),
            ),
           
            MainCard(allPercent:allPercentTask ,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'In Progress',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
                  ),
                ),
                SizedBox(width: 12.w),
                BlocBuilder<TaskCubit, TaskState>(
                  builder: (context, state) => Text(
                    '${state.groupedTasks.keys.length}',
                    style: const TextStyle(
                        color: Color(0xff6E59B4), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 150,
              child: BlocBuilder<TaskCubit, TaskState>(
                buildWhen: (previous, current) {
                  return previous.groupedTasks != current.groupedTasks;
                },
                builder: (context, state) {
                  if (state.taskStatus == TaskStatus.loading &&
                      state.tasks.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.taskStatus == TaskStatus.failure) {
                    return Center(child: Text('Error: ${state.errorMassage}'));
                  }
                  if (state.groupedTasks.isEmpty) {
                    return const Center(
                        child: Text(
                            'No tasks available for the selected filters.'));
                  }

                  final List<String> groupNames =
                      state.groupedTasks.keys.toList();

                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: groupNames.length,
                      itemBuilder: (context, index) {
                        final String groupName = groupNames[index];
                        final List<TaskModel> tasksInGroup =
                            state.groupedTasks[groupName]!;
                        final int completedTasks = tasksInGroup
                            .where((task) => task.type == 'progress')
                            .length;
                        final double completionPercentage = tasksInGroup.isEmpty
                            ? 0.0
                            : completedTasks / tasksInGroup.length;
                        final String projectName =
                            tasksInGroup.first.projectName;

                        return HorizontalList(
                          title: groupName,
                          subTitle: projectName,
                          icon: getIconForTaskType(groupName),
                          value: completionPercentage,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'task group',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
                  ),
                ),
                SizedBox(width: 12.w),
                BlocBuilder<TaskCubit, TaskState>(
                  builder: (context, state) => Text(
                    '${state.groupedTasks.keys.length}',
                    style: const TextStyle(
                        color: Color(0xff6E59B4), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            BlocBuilder<TaskCubit, TaskState>(
              buildWhen: (previous, current) {
                return previous.groupedTasks != current.groupedTasks;
              },
              builder: (context, state) {
                if (state.taskStatus == TaskStatus.loading &&
                    state.tasks.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.taskStatus == TaskStatus.failure) {
                  return Center(child: Text('Error: ${state.errorMassage}'));
                }
                if (state.groupedTasks.isEmpty) {
                  return const Center(
                      child:
                          Text('No tasks available for the selected filters.'));
                }

                final List<String> groupNames =
                    state.groupedTasks.keys.toList();

                return Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: groupNames.length,
                    itemBuilder: (context, index) {
                      final String groupName = groupNames[index];
                      final List<TaskModel> tasksInGroup =
                          state.groupedTasks[groupName]!;
                      final int completedTasks = tasksInGroup
                          .where((task) => task.type == 'done')
                          .length;
                      final double completionPercentage = tasksInGroup.isEmpty
                          ? 0.0
                          : completedTasks / tasksInGroup.length;

                      return CustomListTile(
                        title: groupName,
                        subtitle: '${tasksInGroup.length} Tasks',
                        percent: completionPercentage,
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      );
  },
),
    );
  }
}
