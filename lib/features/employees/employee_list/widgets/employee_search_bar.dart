import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class EmployeeSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onCleared;

  const EmployeeSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onCleared,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return TextField(
          controller: controller,
          onChanged: onChanged,
          textInputAction: .search,
          style: AppTextStyles.body(color: AppColors.textPrimary, fontSize: 15),
          decoration: InputDecoration(
            hintText: AppStrings.searchHint,
            hintStyle: AppTextStyles.body(color: AppColors.textHint, fontSize: 15),
            prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
                    tooltip: 'Clear search',
                    onPressed: onCleared,
                  ),
            filled: true,
            fillColor: AppColors.bgInput,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        );
      },
    );
  }
}
