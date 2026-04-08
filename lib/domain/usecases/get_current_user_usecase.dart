import '../../data/models/user_model.dart';
import '../repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  GetCurrentUserUseCase(this._authRepository);
  final AuthRepository _authRepository;

  UserModel? call() => _authRepository.getCurrentUser();
}
