import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/features/task/presentation/widgets/icon_task_by_group.dart';

class HorizontalList extends StatelessWidget {
  final String title;
  final String subTitle;
  final Icon icon;
  final double value;

  const HorizontalList(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.icon,
      required this.value});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color backgroundColorProgress;
    switch (title) {
      case 'study':
        backgroundColor = Colors.orange.withOpacity(0.1);
        backgroundColorProgress = Colors.orange;
        break;
      case 'work':
        backgroundColor = Colors.pink.withOpacity(0.1);
        backgroundColorProgress = Colors.pink;
        break;
      case 'personal':
        backgroundColor = Colors.purple.withOpacity(0.1);
        backgroundColorProgress = Colors.purple;
        break;
      default:
        backgroundColor = Colors.blue.withOpacity(0.1);
        backgroundColorProgress = Colors.blue;
    }
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      width: 200.w,
      decoration: BoxDecoration(
          borderRadius: BorderRadiusGeometry.circular(12),
          color: backgroundColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [Text(title), Spacer(), getIconForTaskType(title)],
          ),
          Text(
            subTitle,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          LinearProgressIndicator(
            value: value,
            color: backgroundColorProgress,
          )
        ],
      ),
    );
  }
}
