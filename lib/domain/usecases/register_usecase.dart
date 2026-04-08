import '../repositories/auth_repository.dart';

class RegisterUseCase {
  RegisterUseCase(this._authRepository);
  final AuthRepository _authRepository;

  Future<String?> call(String phone, String password) {
    return _authRepository.register(phone, password);
  }
}
