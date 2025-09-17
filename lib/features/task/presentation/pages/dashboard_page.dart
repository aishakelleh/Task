import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/main_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: SizedBox(
              width: double.infinity,
              height: 90.h,
              child: Padding(
                padding: EdgeInsets.only(left: 12.w),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: CircleAvatar(
                        radius: 25.r,
                        child: ClipOval(
                          child: Image.asset(
                            'assets/image/OIP.jpeg',
                            fit: BoxFit.cover,
                            width: 50.w,
                            height: 50.h,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hello!'),
                          Text(
                            'Livia Vaccaro',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16.sp),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 0,
                      child: Icon(
                        Icons.notifications,
                        color: Color(0xff212622),
                        size: 25.sp,
                      ),
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                  ],
                ),
              ),
            ),
          ),
          MainCard(),
          Padding(
            padding: EdgeInsets.only(left: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'In Progress',
                  style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
                ),
                SizedBox(width: 12.w),
                const Text(
                  '6',
                  style: TextStyle(
                      color: Color(0xff6E59B4), fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

        ],
        ),
      ),
    );
  }
}
