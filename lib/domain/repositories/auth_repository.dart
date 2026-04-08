import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<String?> register(String phone, String password);
  Future<UserModel?> login(String phone, String password);
  Future<void> logout();
  UserModel? getCurrentUser();
}
