class User {
  final int id;
  final String firstName;

  const User({required this.id, required this.firstName});

  factory User.fromJson(Map<String, dynamic> json) {
    var firstUser = (json['users'] as List).first;
    return User(
      id: firstUser['id'],
      firstName: firstUser['firstName'],
    );
  }
}
