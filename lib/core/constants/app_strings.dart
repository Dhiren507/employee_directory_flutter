class AppStrings {
  AppStrings._();

  static const String appTitle = 'Employee Directory';
  static const String searchHint = 'Search employees by name...';
  static const String allDepartments = 'All';

  static const String emptyEmployeesTitle = 'No employees found';
  static const String emptyEmployeesMessage = 'There are no employees available right now.';
  static const String emptyFilteredMessage =
      'No employees match your current search or department filter.';
  static const String clearFilters = 'Clear Filters';

  static const String errorTitle = 'Something went wrong';
  static const String retry = 'Retry';
  static const String genericError = 'Unable to load employees. Please try again.';
  static const String networkError = 'No internet connection. Check your network and retry.';
  static const String timeoutError = 'The request timed out. Please try again.';

  static const String employeeDetailsTitle = 'Employee Details';
  static const String emailLabel = 'Email';
  static const String phoneLabel = 'Phone';
  static const String companyLabel = 'Company';
  static const String departmentLabel = 'Department';
  static const String jobTitleLabel = 'Job Title';

  static const String notAvailable = 'Not provided';
  static const String launchContactError = 'Could not open the app for this action.';
  static const String routeNotFound = 'Page not found';
}
