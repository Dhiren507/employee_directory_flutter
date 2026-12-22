import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CommonBackButton extends StatelessWidget {
  final Color color;

  const CommonBackButton({super.key, this.color = AppColors.textPrimary});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: color),
      tooltip: 'Back',
      onPressed: () => Navigator.maybePop(context),
    );
  }
}
