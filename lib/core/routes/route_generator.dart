import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/routes/app_routes.dart';
import 'package:employee_directory/features/employees/data/repositories/employee_repository.dart';
import 'package:employee_directory/features/employees/employee_list/bloc/employee_list_bloc.dart';
import 'package:employee_directory/features/employees/employee_list/screens/employee_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.employeeList:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<EmployeeListBloc>(
            create: (context) => EmployeeListBloc(
              employeeRepository: context.read<EmployeeRepository>(),
            ),
            child: const EmployeeListScreen(),
          ),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text(AppStrings.routeNotFound)),
          ),
        );
    }
  }
}
