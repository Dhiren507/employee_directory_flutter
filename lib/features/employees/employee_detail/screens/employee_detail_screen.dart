import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:employee_directory/core/widgets/common_avatar.dart';
import 'package:employee_directory/core/widgets/common_back_button.dart';
import 'package:employee_directory/features/employees/data/models/employee_model.dart';
import 'package:employee_directory/features/employees/employee_detail/widgets/employee_info_tile.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmployeeDetailScreen extends StatelessWidget {
  final EmployeeModel employee;

  const EmployeeDetailScreen({super.key, required this.employee});

  Future<void> _launchContactUri(BuildContext context, Uri uri) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.launchContactError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgScreen,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: const CommonBackButton(),
        title: Text(
          AppStrings.employeeDetailsTitle,
          style: AppTextStyles.heading(fontSize: 18),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  CommonAvatar(
                    imageUrl: employee.image,
                    initials: employee.initials,
                    size: 112,
                    borderColor: AppColors.primaryLight,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    employee.fullName,
                    style: AppTextStyles.heading(fontSize: 22),
                    textAlign: .center,
                  ),
                  if (employee.company.title.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      employee.company.title,
                      style: AppTextStyles.body(fontSize: 15),
                      textAlign: .center,
                    ),
                  ],
                  if (employee.department.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        employee.department,
                        style: AppTextStyles.label(fontSize: 13),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              clipBehavior: .antiAlias,
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Material(
                color: Colors.transparent,
                child: Column(
                  children: [
                    EmployeeInfoTile(
                      icon: Icons.email_outlined,
                      label: AppStrings.emailLabel,
                      value: employee.email,
                      onTap: () => _launchContactUri(
                        context,
                        Uri(scheme: 'mailto', path: employee.email.trim()),
                      ),
                    ),
                    const Divider(height: 1, indent: 70),
                    EmployeeInfoTile(
                      icon: Icons.phone_outlined,
                      label: AppStrings.phoneLabel,
                      value: employee.phone,
                      onTap: () => _launchContactUri(
                        context,
                        Uri(scheme: 'tel', path: employee.phone.trim()),
                      ),
                    ),
                    const Divider(height: 1, indent: 70),
                    EmployeeInfoTile(
                      icon: Icons.business_outlined,
                      label: AppStrings.companyLabel,
                      value: employee.company.name,
                    ),
                    const Divider(height: 1, indent: 70),
                    EmployeeInfoTile(
                      icon: Icons.groups_outlined,
                      label: AppStrings.departmentLabel,
                      value: employee.department,
                    ),
                    const Divider(height: 1, indent: 70),
                    EmployeeInfoTile(
                      icon: Icons.work_outline_rounded,
                      label: AppStrings.jobTitleLabel,
                      value: employee.company.title,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
