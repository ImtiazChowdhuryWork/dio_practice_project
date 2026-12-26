class SignInUserModel {
  final int id;
  final String name;
  final String email;

  SignInUserModel({
    required this.id,
    required this.name,
    required this.email,
  });

  factory SignInUserModel.fromJson(Map<String, dynamic> json) {
    return SignInUserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }
}
