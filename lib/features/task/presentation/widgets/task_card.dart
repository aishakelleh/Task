import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../model/task_model/task_model.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final iconData = _getIconForTaskType(task.type);

    return Card(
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
                    color: iconData['color']!.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    iconData['icon'],
                    color: iconData['color'],
                    size: 20.sp,
                  ),
                ),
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
                  task.time ?? 'N/A', // <-- التعديل هنا
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                _StatusChip(status: task.status), // <-- التعديل هنا
              ],
            ),
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لتحديد الأيقونة واللون بناءً على نوع المهمة
  Map<String, dynamic> _getIconForTaskType(String? type) {
    // قم بتعديل هذه القيم لتطابق أنواع المهام لديك
    switch (type?.toLowerCase()) {
      case 'work': // مثال
        return {'icon': Icons.shopping_bag_outlined, 'color': Colors.pink};
      case 'personal': // مثال
        return {'icon': Icons.person_outline, 'color': Colors.deepPurple};
      case 'study': // مثال
        return {'icon': Icons.menu_book_outlined, 'color': Colors.orange};
      default:
        return {'icon': Icons.work_outline, 'color': Colors.grey};
    }
  }
}

// ويدجت الحالة تبقى كما هي
class _StatusChip extends StatelessWidget {
  final String? status;
  const _StatusChip({this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    String text;

    switch (status?.toLowerCase()) {
      case 'done':
        backgroundColor = Colors.deepPurple.withOpacity(0.1);
        textColor = Colors.deepPurple;
        text = 'Done';
        break;
      case 'in progress':
        backgroundColor = Colors.orange.withOpacity(0.1);
        textColor = Colors.orange;
        text = 'In Progress';
        break;
      case 'to-do':
      case 'todo': // لدعم كلا الصيغتين
        backgroundColor = Colors.blue.withOpacity(0.1);
        textColor = Colors.blue;
        text = 'To-do';
        break;
      default:
        return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12.sp,
        ),
      ),
    );
  }
}
