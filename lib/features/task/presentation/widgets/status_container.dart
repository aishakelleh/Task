import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class  StatusContainer extends StatelessWidget {
  const  StatusContainer({super.key, required this.text, required this.color});
 final String text;
 final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(color: color,  borderRadius:  BorderRadius.circular(12.r)),
      child: Text(text,style: TextStyle(fontSize: 10.sp),),
    );
  }
}
