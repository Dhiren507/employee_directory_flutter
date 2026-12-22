import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class DepartmentFilterChips extends StatelessWidget {
  final List<String> departments;
  final String selectedDepartment;
  final ValueChanged<String> onSelected;

  const DepartmentFilterChips({
    super.key,
    required this.departments,
    required this.selectedDepartment,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: .horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: departments.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final department = departments[index];
          final isSelected = department == selectedDepartment;

          return ChoiceChip(
            label: Text(
              department,
              style: AppTextStyles.label(
                color: isSelected ? AppColors.white : AppColors.textSecondary,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            selected: isSelected,
            showCheckmark: false,
            backgroundColor: AppColors.white,
            selectedColor: AppColors.primary,
            side: BorderSide(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            onSelected: (_) => onSelected(department),
          );
        },
      ),
    );
  }
}
