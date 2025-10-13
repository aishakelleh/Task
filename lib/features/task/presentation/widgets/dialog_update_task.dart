import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/core/theme/app_colors.dart';
import 'package:todoapp/features/task/presentation/widgets/textformfield_add_project.dart';

import '../../model/add_task/add_task_request/add_task_request.dart';
import '../../model/task_model/task_model.dart';
import '../../model/update_task/update_task_request/update_task_request.dart';
import '../cubit/date_time/date_time_cubit.dart';
import '../cubit/date_time/date_time_state.dart';
import '../cubit/task/task_cubit.dart';
import 'calendar_add_project.dart';

class DialogUpdateTask extends StatefulWidget {
  final TaskModel task;

  const DialogUpdateTask({super.key, required this.task});

  @override
  State<DialogUpdateTask> createState() => _DialogUpdateTaskState();
}

class _DialogUpdateTaskState extends State<DialogUpdateTask> {
  late final TextEditingController taskController;
  late final TextEditingController projectController;
  late final TextEditingController descController;
  late final DateTime startDate;
  late final DateTime endDate;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    taskController = TextEditingController(text: widget.task.taskGroup);
    projectController = TextEditingController(text: widget.task.projectName);
    descController = TextEditingController(text: widget.task.descrition);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final dateTimeCubit = context.read<DateTimeCubit>();

      DateTime? initialStartDate;
      DateTime? initialEndDate;

      try {
        if (widget.task.startDate != null) {
          initialStartDate = DateTime.parse(widget.task.startDate);
        }

        if (widget.task.endDate != null) {
          initialEndDate = DateTime.parse(widget.task.endDate);
        }

        dateTimeCubit.setInitialDates(initialStartDate!, initialEndDate!);

      } catch (e) {
        dateTimeCubit.setInitialDates(startDate, endDate);
      }
    });
  }


  @override
  void dispose() {
    taskController.dispose();
    projectController.dispose();
    descController.dispose();

    super.dispose();
  }



  void updateProject() {
    if (formKey.currentState?.validate() ?? false) {
      final dateTimeState = context.read<DateTimeCubit>().state;

      final updateRequest = UpdateTaskRequestModel(
        taskGroup: taskController.text,
        projectName: projectController.text,
        descrition: descController.text,
        startDate: dateTimeState.selectStartDate,
        endDate: dateTimeState.selectEndDate,
      );


      context.read<TaskCubit>().editTask(
          widget.task.id,
          updateRequest,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Project updated successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Task'),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextformfieldAddProject(
                title: 'Task Name',
                maxlines: 1,
                controller: taskController,
                validator: (value) => (value?.isEmpty ?? true)
                    ? 'Please enter a task name'
                    : null,
              ),
              SizedBox(height: 20.h),
              TextformfieldAddProject(
                controller: projectController,
                title: 'Project Name',
                maxlines: 1,
                validator: (value) => (value?.isEmpty ?? true)
                    ? 'Please enter a project name'
                    : null,
              ),
              SizedBox(height: 20.h),
              TextformfieldAddProject(
                controller: descController,
                title: 'Description',
                maxlines: 4,
                validator: (value) => (value?.isEmpty ?? true)
                    ? 'Please enter a description'
                    : null,
              ),
              SizedBox(height: 30.h),
              BlocBuilder<DateTimeCubit, DateTimeState>(
                builder: (context, dateTimeState) {
                  final dateTimeCubit = context.read<DateTimeCubit>();
                  return Column(
                    children: [
                      CalendarAddProject(
                        title: 'Start Date',
                        date: dateTimeState.selectStartDate ?? DateTime.now(),
                        onPressed: () => dateTimeCubit.selectStartDate(context),
                      ),
                      SizedBox(height: 20.h),
                      CalendarAddProject(
                        title: 'End Date',
                        date: dateTimeState.selectEndDate ?? DateTime.now(),
                        onPressed: () => dateTimeCubit.selectEndDate(context),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 40.h),
              Row(
                children: [
                  Expanded(flex: 1,
                    child: ElevatedButton(
                      onPressed: updateProject,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:Colors.green.shade500,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: const Text(
                        'Edit Task',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),
                  Expanded(flex: 1,
                    child: ElevatedButton(
                      onPressed: ()=>Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: const Text(
                        'Cancle',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),

                ],
              )
            ],
          ),
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(30),
      ),
    );
  }
}
