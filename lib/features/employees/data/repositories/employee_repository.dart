import 'package:employee_directory/core/network/api_exception.dart';
import 'package:employee_directory/features/employees/data/data_providers/employee_api_provider.dart';
import 'package:employee_directory/features/employees/data/models/employee_model.dart';

class EmployeeRepository {
  final EmployeeApiProvider _apiProvider;

  EmployeeRepository({required this._apiProvider});

  Future<List<EmployeeModel>> fetchEmployees() async {
    final json = await _apiProvider.fetchUsersRaw();
    final rawUsers = json['users'];

    if (rawUsers is! List) {
      throw const ApiException('Unexpected response: missing users list.');
    }

    return rawUsers
        .whereType<Map<String, dynamic>>()
        .map(EmployeeModel.fromJson)
        .toList();
  }
}
