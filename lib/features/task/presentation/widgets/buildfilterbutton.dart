import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/task/task_cubit.dart';
import '../cubit/task/task_state.dart';

Padding buildFilterButton(
    {required BuildContext context,
    required TaskState state,
    required FilterType filterType,
    required String text}) {
  final bool isActive = state.activeFilter == filterType;
  final Color activeColor = AppColors.secondaryColor;
  final Color inactiveColor = AppColors.thirdColor;

  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: ElevatedButton(
      onPressed: () {
        if (!isActive) {
          context.read<TaskCubit>().changeTypeFilter(filterType);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? activeColor : inactiveColor,
        foregroundColor: isActive ? Colors.white : AppColors.whitePurple,
        elevation: isActive ? 5 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(text),
    ),
  );
}
