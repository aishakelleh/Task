import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  (Color, IconData) _getStatusStyle() {
    switch (status.toLowerCase()) {
      case 'to do':
        return (Colors.blue, Iconsax.clock_copy);
      case 'in progress':
      case 'progress': // Supports both names
        return (Colors.orange, Iconsax.flash_1_copy);
      case 'done':
        return (Colors.purple, Iconsax.verify_copy);
      default:
        return (Colors.grey, Iconsax.info_circle_copy);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (color, icon) = _getStatusStyle();

    return Chip(
      avatar: Icon(icon, color: color, size: 25.sp),
      label: Text(
        status,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide.none,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
    );
  }
}