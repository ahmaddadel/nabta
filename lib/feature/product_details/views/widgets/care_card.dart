import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabta/core/resources/app_colors.dart';

class CareCard extends StatelessWidget {
  final IconData icon;
  final String text;
  const CareCard({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.mintWhite,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: AppColors.mainColor,),
          ),
          SizedBox(width: 10.w,),
          Text(text, style: TextStyle(color: AppColors.mainColor, fontSize: 14.sp),)
        ],
      ),
    );
  }
}
