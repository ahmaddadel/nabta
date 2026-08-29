import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabta/core/resources/app_assets.dart';
import 'package:nabta/core/resources/app_colors.dart';

class CustomizedProductItem extends StatelessWidget {
  final String image;
  final String name;
  final double price;
  final double rate;

  const CustomizedProductItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 30.h),
      child: Container(
        height: 500.h,
        width: 200.w,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Image.asset(
                  image,
                  height: 175.h,
                  width: 175.w,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  left: 10.w,
                  top: 10.h,
                  child: Container(
                    padding: EdgeInsets.all(5.r),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      color: AppColors.mainColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                "$name",
                textDirection: TextDirection.rtl,
                style: TextStyle(color: AppColors.mainColor, fontSize: 16.sp),
              ),
            ),
            SizedBox(height: 10.h),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    Text(
                      "$rate",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.mainColor,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Icon(Icons.star, color: AppColors.gold, size: 18.sp),
                  ],
                ),
              ),
            ),
            Spacer(),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.buttonColor,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(Icons.add, color: AppColors.white),
                  ),
                  Spacer(),
                  Text("\$ $price", style: TextStyle(color: AppColors.buttonColor)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
