class CompanyModel {
  final String name;
  final String department;
  final String title;

  const CompanyModel({
    required this.name,
    required this.department,
    required this.title,
  });

  factory CompanyModel.fromJson(Map<String, dynamic>? json) {
    return CompanyModel(
      name: (json?['name'] as String?)?.trim() ?? '',
      department: (json?['department'] as String?)?.trim() ?? '',
      title: (json?['title'] as String?)?.trim() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'department': department,
      'title': title,
    };
  }
}

class EmployeeModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String image;
  final CompanyModel company;

  const EmployeeModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
    required this.company,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    final rawCompany = json['company'];
    return EmployeeModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      firstName: (json['firstName'] as String?)?.trim() ?? '',
      lastName: (json['lastName'] as String?)?.trim() ?? '',
      email: (json['email'] as String?)?.trim() ?? '',
      phone: (json['phone'] as String?)?.trim() ?? '',
      image: (json['image'] as String?)?.trim() ?? '',
      company: CompanyModel.fromJson(
        rawCompany is Map<String, dynamic> ? rawCompany : null,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'image': image,
      'company': company.toJson(),
    };
  }

  String get fullName => '$firstName $lastName'.trim();

  String get department => company.department;

  String get initials {
    final first = firstName.isNotEmpty ? firstName[0] : '';
    final last = lastName.isNotEmpty ? lastName[0] : '';
    final combined = '$first$last'.toUpperCase();
    return combined.isEmpty ? '?' : combined;
  }
}
