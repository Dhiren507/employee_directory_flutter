import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/network/api_exception.dart';
import 'package:employee_directory/features/employees/data/models/employee_model.dart';
import 'package:employee_directory/features/employees/data/repositories/employee_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'employee_list_event.dart';
part 'employee_list_state.dart';

class EmployeeListBloc extends Bloc<EmployeeListEvent, EmployeeListState> {
  final EmployeeRepository _employeeRepository;

  EmployeeListBloc({required this._employeeRepository}) : super(const EmployeeListState()) {
    on<EmployeeListFetched>(_onFetched);
    on<EmployeeListRefreshed>(_onRefreshed);
    on<EmployeeSearchChanged>(_onSearchChanged);
    on<EmployeeDepartmentChanged>(_onDepartmentChanged);
    on<EmployeeFiltersCleared>(_onFiltersCleared);
  }

  Future<void> _onFetched(
    EmployeeListFetched event,
    Emitter<EmployeeListState> emit,
  ) async {
    emit(state.copyWith(status: .loading, errorMessage: ''));
    await _loadEmployees(emit);
  }

  Future<void> _onRefreshed(
    EmployeeListRefreshed event,
    Emitter<EmployeeListState> emit,
  ) async {
    await _loadEmployees(emit, isRefresh: true);
  }

  Future<void> _loadEmployees(
    Emitter<EmployeeListState> emit, {
    bool isRefresh = false,
  }) async {
    try {
      final employees = await _employeeRepository.fetchEmployees();
      final departments = _extractDepartments(employees);
      final activeDepartment = departments.contains(state.selectedDepartment)
          ? state.selectedDepartment
          : AppStrings.allDepartments;

      final filtered = _applyFilters(
        employees: employees,
        query: state.searchQuery,
        department: activeDepartment,
      );

      emit(
        state.copyWith(
          status: .loaded,
          allEmployees: employees,
          filteredEmployees: filtered,
          departments: departments,
          selectedDepartment: activeDepartment,
          errorMessage: '',
        ),
      );
    } on ApiException catch (e) {
      debugPrint('EmployeeListBloc ApiException: ${e.message}');
      _emitError(emit, e.message, isRefresh: isRefresh);
    } catch (e, stackTrace) {
      debugPrint('EmployeeListBloc unexpected error: $e');
      debugPrint('$stackTrace');
      _emitError(emit, AppStrings.genericError, isRefresh: isRefresh);
    }
  }

  void _emitError(
    Emitter<EmployeeListState> emit,
    String message, {
    required bool isRefresh,
  }) {
    if (isRefresh && state.allEmployees.isNotEmpty) {
      // Keep existing list visible on a failed pull-to-refresh.
      emit(state.copyWith(status: .loaded, errorMessage: message));
      return;
    }
    emit(state.copyWith(status: .error, errorMessage: message));
  }

  void _onSearchChanged(
    EmployeeSearchChanged event,
    Emitter<EmployeeListState> emit,
  ) {
    final query = event.query;
    final filtered = _applyFilters(
      employees: state.allEmployees,
      query: query,
      department: state.selectedDepartment,
    );

    emit(state.copyWith(searchQuery: query, filteredEmployees: filtered));
  }

  void _onDepartmentChanged(
    EmployeeDepartmentChanged event,
    Emitter<EmployeeListState> emit,
  ) {
    final department = event.department;
    final filtered = _applyFilters(
      employees: state.allEmployees,
      query: state.searchQuery,
      department: department,
    );

    emit(
      state.copyWith(
        selectedDepartment: department,
        filteredEmployees: filtered,
      ),
    );
  }

  void _onFiltersCleared(
    EmployeeFiltersCleared event,
    Emitter<EmployeeListState> emit,
  ) {
    emit(
      state.copyWith(
        searchQuery: '',
        selectedDepartment: AppStrings.allDepartments,
        filteredEmployees: state.allEmployees,
      ),
    );
  }

  /// Derives unique, alphabetically sorted department labels from the API response.
  List<String> _extractDepartments(List<EmployeeModel> employees) {
    final unique = employees
        .map((e) => e.department.trim())
        .where((dept) => dept.isNotEmpty)
        .toSet()
        .toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    return [AppStrings.allDepartments, ...unique];
  }

  /// Combines case-insensitive name search with department filtering locally.
  List<EmployeeModel> _applyFilters({
    required List<EmployeeModel> employees,
    required String query,
    required String department,
  }) {
    final normalizedQuery = query.trim().toLowerCase();

    return employees.where((employee) {
      final matchesDepartment = department == AppStrings.allDepartments ||
          employee.department.toLowerCase() == department.toLowerCase();
      final matchesName = normalizedQuery.isEmpty ||
          employee.fullName.toLowerCase().contains(normalizedQuery);
      return matchesDepartment && matchesName;
    }).toList();
  }

  @override
  void onChange(Change<EmployeeListState> change) {
    debugPrint(
      'EmployeeListBloc: ${change.currentState.status} -> ${change.nextState.status}',
    );
    super.onChange(change);
  }
}
