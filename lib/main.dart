import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/routes/app_routes.dart';
import 'package:employee_directory/core/routes/route_generator.dart';
import 'package:employee_directory/features/employees/data/data_providers/employee_api_provider.dart';
import 'package:employee_directory/features/employees/data/repositories/employee_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final apiProvider = EmployeeApiProvider();
  final employeeRepository = EmployeeRepository(apiProvider: apiProvider);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<EmployeeRepository>.value(value: employeeRepository),
      ],
      child: const EmployeeDirectoryApp(),
    ),
  );
}

class EmployeeDirectoryApp extends StatelessWidget {
  const EmployeeDirectoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: .translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: MaterialApp(
        title: AppStrings.appTitle,
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.employeeList,
        onGenerateRoute: RouteGenerator.generateRoute,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
          scaffoldBackgroundColor: AppColors.bgScreen,
          dividerTheme: const DividerThemeData(
            color: AppColors.divider,
            thickness: 1,
          ),
          appBarTheme: const AppBarTheme(
            surfaceTintColor: Colors.transparent,
            backgroundColor: AppColors.white,
            elevation: 0,
          ),
          splashColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
        ),
      ),
    );
  }
}
