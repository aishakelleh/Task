import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/features/task/presentation/widgets/status_done_todo_progress.dart';

import '../../model/task_model/task_model.dart';
import 'custom_dialog.dart';
import 'icon_task_by_group.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;

  const TaskCard({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    final Icon iconData = getIconForTaskType(task.taskGroup);

    return InkWell(
      onTap: () async => await showDialog(
          context: context,
          builder: (BuildContext context) {
            return TaskDetailsDialog(task: task);
          }),
      child: Card(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.grey.withOpacity(0.1),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    task.projectName, // <-- التعديل هنا
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14.sp,
                    ),
                  ),
                  const Spacer(),
                  Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: iconData.color!.withAlpha(100),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(iconData.icon!)),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                task.taskGroup,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    color: Colors.deepPurple,
                    size: 18.sp,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    task.startDate ?? 'N/A', // <-- التعديل هنا
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  StatusChip(status: task.type),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
