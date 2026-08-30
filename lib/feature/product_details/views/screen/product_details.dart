import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabta/core/cutomized_widgets/customized_button.dart';
import 'package:nabta/core/resources/app_colors.dart';
import 'package:nabta/feature/product_details/views/widgets/care_card.dart';
import 'package:nabta/feature/product_details/views/widgets/header_image.dart';

import '../widgets/quantity_selector.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text("بذور")),
        body: Padding(
          padding: EdgeInsets.all(20.r),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderImage(),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Text(
                      "بذور الريحان العضوية",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: AppColors.mainColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.favorite_border, color: AppColors.mainColor),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.gold),
                    Text("4.7", style: TextStyle(color: AppColors.gold)),
                    SizedBox(width: 5.h),
                    Text("(تقييم 123)"),
                  ],
                ),
                SizedBox(height: 30.h),
                Container(
                  height: 80.h,
                  width: double.infinity,
                  padding: EdgeInsets.only(right: 10.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.mintWhite,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "25 ر.س",
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        "30 ر.س",
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "وصف المنتج",
                  style: TextStyle(fontSize: 22.sp, color: AppColors.mainColor),
                ),
                Text(
                  "بذور ريحان عضوية عالية الجودة، مناسبة للزراعة المنزلية والحدائق. سهلة الزراعة وتمنحك نباتات خضراء صحية برائحة مميزة. ",
                  style: TextStyle(fontSize: 16.sp, color: AppColors.mainColor),
                ),
                SizedBox(height: 16.h),
                Text(
                  "طريقة العناية",
                  style: TextStyle(fontSize: 22.sp, color: AppColors.mainColor),
                ),
                CareCard(
                  text: "الري: يتم ري النبتة بانتظام عند جفاف التربة جزئياً.",
                  icon: Icons.water_drop_outlined,
                ),
                CareCard(
                  text: "الإضاءة: تحتاج إلى إضاءة ساطعة غير مباشرة.",
                  icon: Icons.sunny,
                ),
                CareCard(
                  text: "التسميد: يفضل التسميد مرة كل شهر خلال موسم النمو.",
                  icon: Icons.energy_savings_leaf,
                ),
                QuantitySelector(
                  quantity: quantity,
                  onDecrement: () {
                    setState(() {
                      quantity--;
                    });
                  },
                  onIncrement: () {
                    setState(() {
                      quantity++;
                    });
                  },
                ),
                Row(
                children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.r),
                          color: AppColors.white
                        ),
                        child: Text("المجموع:25 ر.س")),
                  SizedBox(width: 10.w,),
                  Expanded(child: CustomizedButton(title: "اضافة الى سلة"))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
