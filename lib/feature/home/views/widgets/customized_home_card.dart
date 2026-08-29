import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabta/core/resources/app_assets.dart';
import 'package:nabta/core/resources/app_colors.dart';

class CustomizedHomeCard extends StatelessWidget {
  const CustomizedHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300.h,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppImages.mainImg, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: .3)),
          ),
          Positioned(
            right: 20.w,
            top: 20.h,
            child: Text(
              "ازرعها بحب",
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                fontSize: 22.sp,
              ),
            ),
          ),
          Positioned(
            right: 20.w,
            top: 50.h,
            left: 30.w,
            child: Text(
              "كل ما تحتاجه لحديقتك فى مكان واحد",
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                fontSize: 22.sp,
              ),
            ),
          ),
          Positioned(
            right: 20.w,
            top: 150.h,
            child: ElevatedButton(
              style:ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: Text("تسوق الآن",),
            ),
          ),
        ],
      ),
    );
  }
}
