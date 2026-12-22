import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:employee_directory/core/routes/app_routes.dart';
import 'package:employee_directory/features/employees/employee_list/bloc/employee_list_bloc.dart';
import 'package:employee_directory/features/employees/employee_list/widgets/department_filter_chips.dart';
import 'package:employee_directory/features/employees/employee_list/widgets/directory_state_view.dart';
import 'package:employee_directory/features/employees/employee_list/widgets/employee_card.dart';
import 'package:employee_directory/features/employees/employee_list/widgets/employee_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<EmployeeListBloc>().add(const EmployeeListFetched());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<EmployeeListBloc>();
    final nextState = bloc.stream.firstWhere((state) => state.status != .loading);
    bloc.add(const EmployeeListRefreshed());
    await nextState;
  }

  void _clearFilters() {
    _searchController.clear();
    context.read<EmployeeListBloc>().add(const EmployeeFiltersCleared());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgScreen,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          AppStrings.appTitle,
          style: AppTextStyles.heading(fontSize: 20),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: BlocConsumer<EmployeeListBloc, EmployeeListState>(
        listenWhen: (previous, current) =>
            current.status == .loaded &&
            current.errorMessage.isNotEmpty &&
            current.errorMessage != previous.errorMessage,
        listener: (context, state) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage)),
          );
        },
        builder: (context, state) {
          return Column(
            children: [
              Container(
                color: AppColors.white,
                padding: const EdgeInsets.only(top: 12, bottom: 12),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: EmployeeSearchBar(
                        controller: _searchController,
                        onChanged: (query) {
                          context.read<EmployeeListBloc>().add(EmployeeSearchChanged(query));
                        },
                        onCleared: () {
                          _searchController.clear();
                          context.read<EmployeeListBloc>().add(const EmployeeSearchChanged(''));
                        },
                      ),
                    ),
                    if (state.departments.length > 1) ...[
                      const SizedBox(height: 12),
                      DepartmentFilterChips(
                        departments: state.departments,
                        selectedDepartment: state.selectedDepartment,
                        onSelected: (department) {
                          context
                              .read<EmployeeListBloc>()
                              .add(EmployeeDepartmentChanged(department));
                        },
                      ),
                    ],
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: _buildBody(state),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(EmployeeListState state) {
    if (state.status == .initial || state.status == .loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (state.status == .error) {
      return DirectoryStateView(
        icon: Icons.wifi_off_rounded,
        iconColor: AppColors.errorText,
        iconBackgroundColor: AppColors.errorBg,
        title: AppStrings.errorTitle,
        message: state.errorMessage.isNotEmpty ? state.errorMessage : AppStrings.genericError,
        actionLabel: AppStrings.retry,
        onAction: () {
          context.read<EmployeeListBloc>().add(const EmployeeListFetched());
        },
      );
    }

    if (state.filteredEmployees.isEmpty) {
      final hasFilters = state.hasActiveFilters;
      return RefreshIndicator(
        color: AppColors.primary,
        onRefresh: _onRefresh,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height: constraints.maxHeight,
                child: DirectoryStateView(
                  icon: Icons.people_outline_rounded,
                  title: AppStrings.emptyEmployeesTitle,
                  message: hasFilters
                      ? AppStrings.emptyFilteredMessage
                      : AppStrings.emptyEmployeesMessage,
                  actionLabel: hasFilters ? AppStrings.clearFilters : null,
                  onAction: hasFilters ? _clearFilters : null,
                ),
              ),
            );
          },
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: _onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: state.filteredEmployees.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final employee = state.filteredEmployees[index];
          return EmployeeCard(
            employee: employee,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.employeeDetail,
                arguments: employee,
              );
            },
          );
        },
      ),
    );
  }
}
