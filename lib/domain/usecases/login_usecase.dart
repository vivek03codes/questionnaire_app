import '../../data/models/user_model.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  LoginUseCase(this._authRepository);
  final AuthRepository _authRepository;

  Future<UserModel?> call(String phone, String password) {
    return _authRepository.login(phone, password);
  }
}
