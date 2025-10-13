import 'package:flutter/material.dart';

import 'circular_with_text.dart';

Icon getIconForTaskType(String? taskGroup) {
  switch (taskGroup?.toLowerCase()) {
    case 'work':
      return const Icon(
        Icons.shopping_bag_outlined,
        color: Colors.pink,
      );
    case 'personal':
      return const Icon(Icons.person_outline, color: Colors.deepPurple);
    case 'study':
      return const Icon(Icons.menu_book_outlined, color: Colors.orange);
    default:
      return const Icon(Icons.work_outline, color: Colors.grey);
  }
}

// CircularProgressIndicator getCircularProgressIndicatorForTaskType(String? taskGroup, double percent) {
//   switch (taskGroup?.toLowerCase()) {
//     case 'work':
//       return CircularProgressIndicator(
//         value: percent,
//         strokeWidth: 5,
//         valueColor: const AlwaysStoppedAnimation<Color>(Colors.pink),
//         backgroundColor: Colors.grey.withOpacity(0.3),
//       );
//     case 'personal':
//       return CircularProgressIndicator(
//         value: percent,
//         strokeWidth: 5,
//         valueColor: const AlwaysStoppedAnimation<Color>(Colors.deepPurple),
//         backgroundColor: Colors.grey.withOpacity(0.3),
//       );
//     case 'study':
//       return CircularProgressIndicator(
//         value: percent,
//         strokeWidth: 5,
//         valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
//         backgroundColor: Colors.grey.withOpacity(0.3),
//       );
//     default:
//       return CircularProgressIndicator(
//         value: percent,
//         strokeWidth: 5,
//         valueColor: const AlwaysStoppedAnimation<Color>(Colors.grey),
//         backgroundColor: Colors.grey.withOpacity(0.3),
//       );
//   }
// }
Widget getCircularProgressWidgetForTaskType(String? taskGroup, double percent) {
  Color progressColor;

  switch (taskGroup?.toLowerCase()) {
    case 'work':
      progressColor = Colors.pink;
      break;
    case 'personal':
      progressColor = Colors.deepPurple;
      break;
    case 'study':
      progressColor = Colors.orange;
      break;
    default:
      progressColor = Colors.grey;
  }

  return CircularProgressWithText(
    value: percent,
    color: progressColor,
  );
}