part of 'employee_list_bloc.dart';

sealed class EmployeeListEvent {
  const EmployeeListEvent();
}

final class EmployeeListFetched extends EmployeeListEvent {
  const EmployeeListFetched();
}

final class EmployeeListRefreshed extends EmployeeListEvent {
  const EmployeeListRefreshed();
}

final class EmployeeSearchChanged extends EmployeeListEvent {
  final String query;

  const EmployeeSearchChanged(this.query);
}

final class EmployeeDepartmentChanged extends EmployeeListEvent {
  final String department;

  const EmployeeDepartmentChanged(this.department);
}

final class EmployeeFiltersCleared extends EmployeeListEvent {
  const EmployeeFiltersCleared();
}
