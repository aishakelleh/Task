import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart'; // To access the Cubit
import 'package:todoapp/core/theme/app_colors.dart';
import 'package:todoapp/features/task/model/task_model/task_model.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_cubit.dart';

import 'detail_row.dart';
import 'status_chip.dart';

class TaskDetailsDialog extends StatelessWidget {
  final TaskModel task;

  const TaskDetailsDialog({
    super.key,
    required this.task,
  });

// A helper method to determine the next status for display purposes
  String? getNextStatus(String currentStatus) {
    switch (currentStatus.toLowerCase()) {
      case 'to do':
        return 'progress';
      case 'progress':
        return 'done';
      default:
        return null; // No next status if it's 'done' or something else
    }
  }

  @override
  Widget build(BuildContext context) {
    final nextStatus = getNextStatus(task.type);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      elevation: 5,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// --- Header: Project Name and Status Chip ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    task.projectName,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                StatusChip(status: task.type),
              ],
            ),

            const Divider(height: 32),

// --- Task Details ---
            DetailRow(
              icon: Iconsax.tag_copy,
              title: 'Group',
              value: task.taskGroup,
            ),
            SizedBox(height: 16.h),
            DetailRow(
              icon: Iconsax.calendar_1_copy,
              title: 'Start Date',
              value: task.startDate,
            ),
            SizedBox(height: 16.h),
            DetailRow(
              icon: Iconsax.calendar_2_copy,
              title: 'End Date',
              value: task.endDate,
            ),

            SizedBox(height: 32.h),

// --- Action Buttons ---
            Row(
              children: [
// Close Button
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.shade200,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r)),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ),
// Conditionally render the "Next Status" button
                if (nextStatus != null) ...[
                  SizedBox(width: 16.w),
// Next Status Button
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        // Use your primary color
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r)),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () {
// Call the cubit function to change the status
                        context.read<TaskCubit>().changeStatus(task.id);
// Close the dialog immediately for a better UX
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        'Set to "$nextStatus"',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
