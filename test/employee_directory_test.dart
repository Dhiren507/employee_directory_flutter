import 'package:employee_directory/core/network/api_exception.dart';
import 'package:employee_directory/features/employees/data/data_providers/employee_api_provider.dart';
import 'package:employee_directory/features/employees/data/models/employee_model.dart';
import 'package:employee_directory/features/employees/data/repositories/employee_repository.dart';
import 'package:employee_directory/features/employees/employee_list/bloc/employee_list_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeEmployeeRepository extends EmployeeRepository {
  final Future<List<EmployeeModel>> Function() handler;

  _FakeEmployeeRepository(this.handler)
      : super(apiProvider: EmployeeApiProvider());

  @override
  Future<List<EmployeeModel>> fetchEmployees() => handler();
}

void main() {
  const sampleEmployees = [
    EmployeeModel(
      id: 1,
      firstName: 'Terry',
      lastName: 'Medhurst',
      email: 'terry@example.com',
      phone: '010-692-6593',
      image: 'https://example.com/1.png',
      company: CompanyModel(
        name: 'Acme Corp',
        department: 'Engineering',
        title: 'Developer',
      ),
    ),
    EmployeeModel(
      id: 2,
      firstName: 'Sheldon',
      lastName: 'Quigley',
      email: 'sheldon@example.com',
      phone: '111-222-3333',
      image: 'https://example.com/2.png',
      company: CompanyModel(
        name: 'Beta LLC',
        department: 'Sales',
        title: 'Account Executive',
      ),
    ),
    EmployeeModel(
      id: 3,
      firstName: 'Terrill',
      lastName: 'Hills',
      email: 'terrill@example.com',
      phone: '444-555-6666',
      image: 'https://example.com/3.png',
      company: CompanyModel(
        name: 'Acme Corp',
        department: 'Engineering',
        title: 'QA Engineer',
      ),
    ),
  ];

  group('EmployeeModel', () {
    test('parses valid JSON and exposes computed getters', () {
      final employee = EmployeeModel.fromJson({
        'id': 1,
        'firstName': 'Terry',
        'lastName': 'Medhurst',
        'email': 'terry@example.com',
        'phone': '010-692-6593',
        'image': 'https://example.com/1.png',
        'company': {
          'name': 'Acme Corp',
          'department': 'Engineering',
          'title': 'Developer',
        },
      });

      expect(employee.id, 1);
      expect(employee.fullName, 'Terry Medhurst');
      expect(employee.initials, 'TM');
      expect(employee.department, 'Engineering');
      expect(employee.company.name, 'Acme Corp');
      expect(employee.company.title, 'Developer');
    });

    test('handles missing and null fields safely', () {
      final employee = EmployeeModel.fromJson({
        'id': null,
        'firstName': null,
        'lastName': 'Solo',
        'company': null,
      });

      expect(employee.id, 0);
      expect(employee.fullName, 'Solo');
      expect(employee.initials, 'S');
      expect(employee.email, '');
      expect(employee.department, '');
      expect(employee.company.name, '');
    });
  });

  group('EmployeeListBloc', () {
    test('loads employees and derives sorted unique departments', () async {
      final repo = _FakeEmployeeRepository(() async => sampleEmployees);
      final bloc = EmployeeListBloc(employeeRepository: repo);

      final states = <EmployeeListState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const EmployeeListFetched());
      await Future<void>.delayed(Duration.zero);

      expect(states.first.status, EmployeeListStatus.loading);
      expect(states.last.status, EmployeeListStatus.loaded);
      expect(states.last.filteredEmployees.length, 3);
      expect(states.last.departments, ['All', 'Engineering', 'Sales']);

      await sub.cancel();
      await bloc.close();
    });

    test('combines case-insensitive search and department filter locally', () async {
      final repo = _FakeEmployeeRepository(() async => sampleEmployees);
      final bloc = EmployeeListBloc(employeeRepository: repo);

      bloc.add(const EmployeeListFetched());
      await Future<void>.delayed(Duration.zero);

      bloc.add(const EmployeeDepartmentChanged('Engineering'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.filteredEmployees.length, 2);

      bloc.add(const EmployeeSearchChanged('TERRY'));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.filteredEmployees.map((e) => e.id).toList(), [1]);

      bloc.add(const EmployeeFiltersCleared());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.filteredEmployees.length, 3);
      expect(bloc.state.selectedDepartment, 'All');
      expect(bloc.state.searchQuery, '');

      await bloc.close();
    });

    test('emits error state with friendly message on ApiException', () async {
      final repo = _FakeEmployeeRepository(
        () async => throw const ApiException('No internet connection.'),
      );
      final bloc = EmployeeListBloc(employeeRepository: repo);

      bloc.add(const EmployeeListFetched());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.status, EmployeeListStatus.error);
      expect(bloc.state.errorMessage, 'No internet connection.');

      await bloc.close();
    });
  });
}
