import 'package:employee_directory/core/constants/api_endpoints.dart';
import 'package:employee_directory/core/network/api_client.dart';

class EmployeeApiProvider {
  final ApiClient _apiClient;

  EmployeeApiProvider({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient.instance;

  Future<Map<String, dynamic>> fetchUsersRaw() {
    return _apiClient.getJson(ApiEndpoints.users);
  }
}
