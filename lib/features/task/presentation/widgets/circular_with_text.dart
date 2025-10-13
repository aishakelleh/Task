import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CircularProgressWithText extends StatelessWidget {
  final double value;
  final Color color;
  final double strokeWidth;

  const CircularProgressWithText({
    super.key,
    required this.value,
    required this.color,
    this.strokeWidth = 7.0,
  });

  @override
  Widget build(BuildContext context) {
    final int percentage = (value * 100).toInt();

    return SizedBox(
      width: 45.w,
      height: 45.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 45.w,
            height: 45.h,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: strokeWidth,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              backgroundColor: Colors.grey.withOpacity(0.3),
            ),
          ),
          Center(
            child: Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
