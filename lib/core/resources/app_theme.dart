import 'package:flutter/material.dart';
import 'package:nabta/core/resources/app_colors.dart';

abstract class AppTheme {
   static ThemeData lightTheme = ThemeData(
     appBarTheme: AppBarTheme(
       centerTitle: true,
       color: AppColors.white,
       titleTextStyle: TextStyle(
         color: AppColors.mainColor,
          fontSize: 22,
         fontWeight: FontWeight.bold
       )
     ),
     scaffoldBackgroundColor: AppColors.backgroundColor
   );
}
