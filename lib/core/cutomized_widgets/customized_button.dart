import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

class CustomizedButton extends StatelessWidget {
  final String title;
  const CustomizedButton({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
    style:ElevatedButton.styleFrom(
    backgroundColor: AppColors.buttonColor,
    foregroundColor: Colors.white,
    ),
    onPressed: () {},
    child: Text(title,),
    );
  }
}
