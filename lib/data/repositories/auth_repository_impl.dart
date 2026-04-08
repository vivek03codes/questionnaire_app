import '../../domain/repositories/auth_repository.dart';
import '../datasources/local_storage_service.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._storage);
  final LocalStorageService _storage;

  @override
  UserModel? getCurrentUser() => _storage.getCurrentUser();

  @override
  Future<UserModel?> login(String phone, String password) async {
    final users = _storage.getUsers();
    final index = users.indexWhere((u) => u.phone == phone && u.password == password);
    if (index < 0) return null;
    final user = users[index];
    await _storage.saveCurrentUser(user);
    return user;
  }

  @override
  Future<void> logout() async {
    await _storage.clearCurrentUser();
  }

  @override
  Future<String?> register(String phone, String password) async {
    final users = _storage.getUsers();
    if (users.any((u) => u.phone == phone)) {
      return 'Phone already exists';
    }
    users.add(UserModel(phone: phone, password: password));
    await _storage.saveUsers(users);
    return null;
  }
}
