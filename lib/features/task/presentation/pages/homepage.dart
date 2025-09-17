
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/core/theme/app_colors.dart';
import 'package:todoapp/features/task/presentation/cubit/manager/manager_cubit.dart';
import 'package:todoapp/features/task/presentation/pages/calender_page.dart';
import 'package:todoapp/features/task/presentation/pages/dashboard_page.dart';
import 'package:todoapp/features/task/presentation/pages/files_page.dart';
import 'package:todoapp/features/task/presentation/pages/profile_page.dart';

import '../widgets/bottom_nav_bar.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  List<Widget> pages = [
    DashboardPage(),
    CalenderPage(),
    FilesPage(),
    ProfilePage(),

  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        itemBuilder: (context, index) => pages[index],
        controller: context.read<ManagerCubit>().controller,
        onPageChanged:(value) => context.read<ManagerCubit>().changePage(value) ,
        itemCount: pages.length,
      ),
      floatingActionButton: Container(
          decoration: BoxDecoration(boxShadow: [
            BoxShadow(
              offset: const Offset(0, 7),spreadRadius: 4,blurRadius: 5,
              color: AppColors.thirdColor,
            )
          ],
          shape: BoxShape.circle
          ),
          child: FloatingActionButton(
            onPressed: () {
            },
            shape: const CircleBorder(),
            backgroundColor: AppColors.secondaryColor,
            elevation: 0.5,
            child: const Icon(
              Icons.add,
              color: Colors.white,

            ),
          ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
