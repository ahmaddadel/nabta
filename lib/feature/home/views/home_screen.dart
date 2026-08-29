import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabta/core/dummy_data/dummy_data.dart';
import 'package:nabta/core/resources/app_colors.dart';
import 'package:nabta/feature/home/views/widgets/customized_category_item.dart';
import 'package:nabta/feature/home/views/widgets/customized_home_card.dart';
import 'package:nabta/feature/home/views/widgets/customized_product_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("نبتة"),
        leading: Icon(Icons.shopping_cart),
        actions: [Icon(Icons.add_alert_sharp)],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomizedHomeCard(),
            SizedBox(height: 20.h),
            Text(
              "التصنيفات",
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: AppColors.mainColor,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final category = DummyData.categories[index];
                  return CustomizedCategoryItem(
                    name: category["name"]!,
                    image: category["image"]!,
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(width: 20.w);
                },
                itemCount: DummyData.categories.length,
              ),
            ),
            Text(
              "المنتجات المميزة",
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: AppColors.mainColor,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: DummyData.products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 0.70,
                ),
                itemBuilder: (context, index) {
                  final product = DummyData.products[index];
                  return CustomizedProductItem(
                      name: product["name"],
                      image: product["image"],
                      price: product["price"],
                      rate: product["rating"],);
                },
              ),
            ),
          ],
        ),
      ),

    );
  }
}
