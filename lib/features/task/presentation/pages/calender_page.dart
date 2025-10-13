// lib/features/task/presentation/pages/calender_page.dart

import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../model/task_model/task_model.dart';
import '../cubit/date_time/date_time_cubit.dart';
import '../cubit/date_time/date_time_state.dart';
import '../cubit/task/task_cubit.dart';
import '../cubit/task/task_state.dart';
import '../widgets/buildfilterbutton.dart';
import '../widgets/dialog_delete.dart';
import '../widgets/dialog_update_task.dart';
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
      onRefresh: () => context.read<TaskCubit>().getTasks(),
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
                    const Expanded(flex: 1, child: Icon(Iconsax.notification))],
                ),
              ),
            ),
          ),

          Expanded(
            flex: 2,
            child: BlocBuilder<DateTimeCubit, DateTimeState>(
              builder: (context, dateTimeState) {
                return SizedBox(
                  height: 100.h,
                  child: DatePicker(
                    DateTime.now(),
                    initialSelectedDate: dateTimeState.initialSelectedDate,
                    selectionColor: AppColors.secondaryColor,
                    onDateChange: (date) {
                      // 1. تحديث حالة التاريخ
                      context.read<DateTimeCubit>().selectCalender(date);
                      // 2. إخبار TaskCubit بتطبيق فلتر التاريخ الجديد
                      context.read<TaskCubit>().changeDateFilter(date);
                    },
                  ),
                );
              },
            ),
          ),

          // --- أزرار الفلترة حسب النوع ---
          Expanded(
            flex: 1,
            child: BlocBuilder<TaskCubit, TaskState>(
              // إعادة البناء فقط عند تغيير الفلتر النشط
              buildWhen: (previous, current) =>
              previous.activeFilter != current.activeFilter,
              builder: (context, taskState) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: FilterType.values.map((filter) {
                        return buildFilterButton(
                          context: context,
                          // تمرير الحالة الحالية للـ widget
                          state: taskState,
                          filterType: filter,
                          // تحويل اسم الـ enum إلى نص (مثال: 'inProgress' -> 'In Progress')
                          text: filter.name[0].toUpperCase() +
                              filter.name.substring(1),
                        );
                      }).toList(),
                    ),
                  ),
                );
              },
            ),
          ),
          // --- قائمة المهام ---
          Expanded(
            flex: 6,
            child: BlocBuilder<TaskCubit, TaskState>(
              // إصلاح buildWhen
              buildWhen: (previous, current) {
                return previous.filteredTasks != current.filteredTasks ||
                    previous.taskStatus != current.taskStatus;
              },
              builder: (context, state) {
                // عرض التحميل فقط عند أول مرة (القائمة فارغة)
                if (state.taskStatus == TaskStatus.loading &&
                    state.tasks.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.taskStatus == TaskStatus.failure) {
                  return Center(child: Text('Error: ${state.errorMassage}'));
                }
                if (state.filteredTasks.isEmpty) {
                  return const Center(
                      child:
                      Text('No tasks available for the selected filters.'));
                }
                // عرض القائمة المفلترة
                return ListView.builder(
                  itemCount: state.filteredTasks.length,
                  itemBuilder: (context, index) {
                    final TaskModel task = state.filteredTasks[index];
                    // ... بقية الكود (Slidable, TaskCard) يبقى كما هو ...
                    return Slidable(
                      direction: Axis.horizontal,
                      endActionPane: ActionPane(
                          motion: const BehindMotion(),
                          extentRatio: 0.3,
                          children: [
                            SlidableAction(
                              onPressed: (context) {
                                showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return DialogDelete(task: task,);
                                    });
                              },
                              backgroundColor: Colors.red.shade300,
                              foregroundColor: Colors.black,
                              label: 'delete',
                              borderRadius: BorderRadius.circular(12),
                              icon: Icons.delete,
                            ),
                          ]),
                      startActionPane: ActionPane(
                          motion: const StretchMotion(),
                          extentRatio: 0.3,
                          children: [
                            SlidableAction(
                              onPressed: (context) {
                                showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return DialogUpdateTask(task: task);
                                    });
                              },
                              backgroundColor: Colors.green.shade500,
                              foregroundColor: Colors.white,
                              label: 'Update',
                              borderRadius: BorderRadius.circular(12),
                              icon: Icons.edit,
                            )
                          ]),
                      child: TaskCard(task: task),
                    );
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
