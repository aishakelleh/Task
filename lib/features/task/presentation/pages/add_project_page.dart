import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/core/theme/app_colors.dart';
import 'package:todoapp/features/task/model/add_task/add_task_request/add_task_request.dart';
import 'package:todoapp/features/task/presentation/cubit/date_time/date_time_cubit.dart';
import 'package:todoapp/features/task/presentation/cubit/date_time/date_time_state.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_cubit.dart';
import 'package:todoapp/features/task/presentation/widgets/calendar_add_project.dart';
import 'package:todoapp/features/task/presentation/widgets/textformfield_add_project.dart';

import '../../../../core/di/dependecy_injection.dart';

class AddProjectPage extends StatefulWidget {
  const AddProjectPage({super.key});

  @override
  State<AddProjectPage> createState() => _AddProjectPageState();
}

class _AddProjectPageState extends State<AddProjectPage> {
  late final TextEditingController taskController;
  late final TextEditingController projectController;
  late final TextEditingController descController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    taskController = TextEditingController();
    projectController = TextEditingController();
    descController = TextEditingController();
  }

  @override
  void dispose() {
    taskController.dispose();
    projectController.dispose();
    descController.dispose();
    super.dispose();
  }

  void _addProject() {
    if (_formKey.currentState?.validate() ?? false) {
      final taskCubit = context.read<TaskCubit>();
      final dateTimeState = context.read<DateTimeCubit>().state;

      // هنا نقوم بالتحويل إلى String عند الإرسال (وهذا صحيح)
      final request = AddTaskRequestModel(
        taskGroup: taskController.text,
        projectName: projectController.text,
        descrition: descController.text,
        startDate: dateTimeState.selectStartDate.toString(),
        endDate: dateTimeState.selectEndDate.toString(),
      );

      taskCubit.createTask(addTaskRequestModel: request);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Project added successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(
            title: Text(
              'Add Project',
              style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
          ),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextformfieldAddProject(
                    title: 'Task Name',
                    maxlines: 1,
                    controller: taskController,
                    validator: (value) => (value?.isEmpty ?? true) ? 'Please enter a task name' : null,
                  ),
                  SizedBox(height: 20.h),
                  TextformfieldAddProject(
                    controller: projectController,
                    title: 'Project Name',
                    maxlines: 1,
                    validator: (value) => (value?.isEmpty ?? true) ? 'Please enter a project name' : null,
                  ),
                  SizedBox(height: 20.h),
                  TextformfieldAddProject(
                    controller: descController,
                    title: 'Description',
                    maxlines: 4,
                    validator: (value) => (value?.isEmpty ?? true) ? 'Please enter a description' : null,
                  ),
                  SizedBox(height: 30.h),

                  BlocBuilder<DateTimeCubit, DateTimeState>(
                    builder: (context, dateTimeState) {
                      final dateTimeCubit = context.read<DateTimeCubit>();
                      return Column(
                        children: [
                          // 🔽🔽🔽 التعديل الحاسم هنا 🔽🔽🔽
                          CalendarAddProject(
                            title: 'Start Date',
                            // إذا كان selectStartDate هو null، استخدم تاريخ اليوم كقيمة افتراضية للعرض
                            date: dateTimeState.selectStartDate ?? DateTime.now(),
                            onPressed: () => dateTimeCubit.selectStartDate(context),
                          ),
                          SizedBox(height: 20.h),
                          // 🔽🔽🔽 والتعديل الحاسم هنا 🔽🔽🔽
                          CalendarAddProject(
                            title: 'End Date',
                            // إذا كان selectEndDate هو null، استخدم تاريخ اليوم كقيمة افتراضية للعرض
                            date: dateTimeState.selectEndDate ?? DateTime.now(),
                            onPressed: () => dateTimeCubit.selectEndDate(context),
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 40.h),
                  ElevatedButton(
                    onPressed: _addProject,
                    // ... (style)
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Add Project',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
  }
}
