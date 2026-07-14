class User {
  int id;
  String username;
  String email;
  String firstName;
  String lastName;
  String image;
  String accessToken;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.image,
    this.accessToken = "",
  });

  static User fromMap(Map<String, dynamic> map) {
    return User(
      id: map["id"],
      username: map["username"],
      email: map["email"] ?? "",
      firstName: map["firstName"] ?? "",
      lastName: map["lastName"] ?? "",
      image: map["image"] ?? "",
      accessToken: map["accessToken"] ?? "",
    );
  }
}
