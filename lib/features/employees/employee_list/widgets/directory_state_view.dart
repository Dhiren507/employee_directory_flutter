import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:employee_directory/core/widgets/common_button.dart';
import 'package:flutter/material.dart';

class DirectoryStateView extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const DirectoryStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.iconColor = AppColors.primary,
    this.iconBackgroundColor = AppColors.primaryLight,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: .min,
          children: [
            Container(
              height: 68,
              width: 68,
              decoration: BoxDecoration(
                color: iconBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: iconColor),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTextStyles.heading(fontSize: 18),
              textAlign: .center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTextStyles.body(),
              textAlign: .center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              CommonButton(
                label: actionLabel!,
                onPressed: onAction,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
