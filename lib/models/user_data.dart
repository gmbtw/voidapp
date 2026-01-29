class UserData {
  final int id;
  final String firstName;
  final String lastName;
  final String email;

  UserData({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
    );
  }
}
