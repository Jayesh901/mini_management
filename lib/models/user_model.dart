class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String image;
  final String username;
  final String department;
  final String gender;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
    required this.username,
    this.department = 'Engineering',
    this.gender = 'male',
  });

  String get fullName => '$firstName $lastName';

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final gender = json['gender'] ?? 'male';
    final defaultImage = gender.toLowerCase() == 'female'
        ? 'https://avatar.iran.liara.run/public/girl'
        : 'https://avatar.iran.liara.run/public/boy';

    return UserModel(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      image: (json['image'] == null || json['image'].toString().isEmpty)
          ? defaultImage
          : json['image'],
      username: json['username'] ?? '',
      department: json['company']?['department'] ?? 'Engineering',
      gender: gender,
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
      'username': username,
      'department': department,
      'gender': gender,
    };
  }
}
