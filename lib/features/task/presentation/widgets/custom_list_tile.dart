import 'package:flutter/material.dart';

import 'icon_task_by_group.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.percent});

  final String title;
  final String subtitle;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(15),
        color: Colors.white,
      ),
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(2),
      child: ListTile(
        leading: getIconForTaskType(title),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: getCircularProgressWidgetForTaskType(title, percent),
      ),
    );
  }
}
