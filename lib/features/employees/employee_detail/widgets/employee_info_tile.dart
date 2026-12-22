import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class EmployeeInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const EmployeeInfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEmpty = value.trim().isEmpty;
    final displayValue = isEmpty ? AppStrings.notAvailable : value;
    final isInteractive = !isEmpty && onTap != null;

    return InkWell(
      onTap: isInteractive ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 20, color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.body(fontSize: 12, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    displayValue,
                    style: AppTextStyles.heading(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isEmpty ? AppColors.textHint : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            if (isInteractive) ...[
              const SizedBox(width: 8),
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Icon(
                  Icons.arrow_outward_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
