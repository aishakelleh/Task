import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todoapp/core/theme/app_colors.dart';
import 'package:todoapp/features/task/presentation/cubit/manager/manager_cubit.dart';
import 'package:todoapp/features/task/presentation/cubit/manager/manager_state.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ManagerCubit, ManagerState>(
      builder: (context, state) {
        int currentIndex = state.pageIndex;
        return Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: BottomAppBar(
             padding: const EdgeInsets.all(20),
            shadowColor: Colors.black,
            notchMargin: 8,
            color: AppColors.primaryColor,
            shape: const CircularNotchedRectangle(),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: IconButton(
                    iconSize: currentIndex == 0 ? 25.sp : 20.sp,
                    color: currentIndex == 0
                        ? AppColors.secondaryColor
                        : AppColors.thirdColor,
                    onPressed: () {
                      context.read<ManagerCubit>().changePage(0);
                    },
                    icon: const Icon(Icons.home),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: IconButton(
                    iconSize: currentIndex == 1 ? 25.sp : 20.sp,
                    color: currentIndex == 1
                        ? AppColors.secondaryColor
                        : AppColors.thirdColor,
                    onPressed: () {
                      context.read<ManagerCubit>().changePage(1);
                    },
                    icon: const Icon(Icons.calendar_month),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: IconButton(
                    color: currentIndex == 2
                        ? AppColors.secondaryColor
                        : AppColors.thirdColor,
                    iconSize: currentIndex == 2 ? 25.sp : 20.sp,
                    onPressed: () {
                      context.read<ManagerCubit>().changePage(2);
                    },
                    icon: const Icon(
                      Icons.article_outlined,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: IconButton(
                    iconSize: currentIndex == 3 ? 25.sp : 20.sp,
                    color: currentIndex == 3
                        ? AppColors.secondaryColor
                        : AppColors.thirdColor,
                    onPressed: () {
                      context.read<ManagerCubit>().changePage(3);
                    },
                    icon: const Icon(Icons.person_2),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
