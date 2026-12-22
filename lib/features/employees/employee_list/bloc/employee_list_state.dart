part of 'employee_list_bloc.dart';

enum EmployeeListStatus { initial, loading, loaded, error }

final class EmployeeListState {
  final EmployeeListStatus status;
  final List<EmployeeModel> allEmployees;
  final List<EmployeeModel> filteredEmployees;
  final List<String> departments;
  final String selectedDepartment;
  final String searchQuery;
  final String errorMessage;

  const EmployeeListState({
    this.status = .initial,
    this.allEmployees = const [],
    this.filteredEmployees = const [],
    this.departments = const [AppStrings.allDepartments],
    this.selectedDepartment = AppStrings.allDepartments,
    this.searchQuery = '',
    this.errorMessage = '',
  });

  bool get hasActiveFilters =>
      searchQuery.trim().isNotEmpty || selectedDepartment != AppStrings.allDepartments;

  EmployeeListState copyWith({
    EmployeeListStatus? status,
    List<EmployeeModel>? allEmployees,
    List<EmployeeModel>? filteredEmployees,
    List<String>? departments,
    String? selectedDepartment,
    String? searchQuery,
    String? errorMessage,
  }) {
    return EmployeeListState(
      status: status ?? this.status,
      allEmployees: allEmployees ?? this.allEmployees,
      filteredEmployees: filteredEmployees ?? this.filteredEmployees,
      departments: departments ?? this.departments,
      selectedDepartment: selectedDepartment ?? this.selectedDepartment,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
