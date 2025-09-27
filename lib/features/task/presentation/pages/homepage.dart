import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/core/di/dependecy_injection.dart';
import 'package:todoapp/core/theme/app_colors.dart';
import 'package:todoapp/features/task/presentation/cubit/manager/manager_cubit.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_cubit.dart';
import 'package:todoapp/features/task/presentation/pages/add_project_page.dart';
import 'package:todoapp/features/task/presentation/pages/calender_page.dart';
import 'package:todoapp/features/task/presentation/pages/dashboard_page.dart';
import 'package:todoapp/features/task/presentation/pages/files_page.dart';
import 'package:todoapp/features/task/presentation/pages/profile_page.dart';

import '../cubit/date_time/date_time_cubit.dart';
import '../widgets/bottom_nav_bar.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  List<Widget> pages =const [
    DashboardPage(),
    CalenderPage(),
    FilesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.whitePurple,
                Colors.white
              ],
              begin: AlignmentDirectional.topStart,
              end:  AlignmentDirectional.bottomEnd,
            ),
          ),
          child: PageView.builder(
            itemBuilder: (context, index) => pages[index],
            controller: context.read<ManagerCubit>().controller,
            //هي يعني انتقل للصفحة يلي بعدا يعني ببين معي بالناف بار انو عبنتقل بدونا مارح يبين الانتقال تحت
            onPageChanged: context.read<ManagerCubit>().changePage,
            //وهي يعني الانتقال بين الصفحات
            itemCount: pages.length,
          ),
        ),
        floatingActionButton: Container(
          decoration: BoxDecoration(boxShadow: [
            BoxShadow(
              offset: const Offset(0, 7),
              spreadRadius: 4,
              blurRadius: 5,
              color: AppColors.thirdColor,
            )
          ], shape: BoxShape.circle),
          child: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddProjectPage(),
                ),
              );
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
        resizeToAvoidBottomInset: false,
      ),
    );
  }
}
