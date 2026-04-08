class UserModel {
  UserModel({
    required this.phone,
    required this.password,
  });

  final String phone;
  final String password;

  String get email => '$phone@app.local';

  Map<String, dynamic> toJson() => {'phone': phone, 'password': password};

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(phone: json['phone'] as String, password: json['password'] as String);
  }
}
