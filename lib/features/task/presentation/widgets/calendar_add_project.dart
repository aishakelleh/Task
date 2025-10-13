import 'package:flutter/material.dart';
import 'package:todoapp/core/theme/app_colors.dart';

class CalendarAddProject extends StatelessWidget {
  final String title;
  final DateTime date;
  final void Function() onPressed;

  const CalendarAddProject(
      {super.key,
      required this.title,
      required this.date,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      shadowColor: Colors.black,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Icon(
              Icons.calendar_month_sharp,
              color: AppColors.secondaryColor,
            ),
          ),
          const Spacer(
            flex: 1,
          ),
          Column(
            children: [
              Text(
                title,
                style: TextStyle(color: AppColors.fourthColor, fontSize: 13),
              ),
              Text(
                "${date.day} / ${date.month} / ${date.year}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Spacer(
            flex: 5,
          ),
          IconButton(
              onPressed: onPressed,
              icon: const Icon(
                Icons.arrow_drop_down_outlined,
                size: 35,
                color: Colors.black,
              ))
        ],
      ),
    );
  }
}
