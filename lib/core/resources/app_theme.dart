import 'package:flutter/material.dart';
import 'package:nabta/core/resources/app_colors.dart';

abstract class AppTheme {
   static ThemeData lightTheme = ThemeData(
     appBarTheme: AppBarTheme(
       centerTitle: true,
       color: AppColors.mainColor,
       titleTextStyle: TextStyle(
         color: AppColors.white,
          fontSize: 22,
         fontWeight: FontWeight.bold
       ),
       iconTheme: IconThemeData(
         color: AppColors.white
       )
     ),
     scaffoldBackgroundColor: AppColors.backgroundColor
   );
}
