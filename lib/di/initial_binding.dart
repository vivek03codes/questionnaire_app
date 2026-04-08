import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../data/datasources/local_storage_service.dart';
import '../data/datasources/location_service.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../data/repositories/questionnaire_repository_impl.dart';
import '../data/repositories/submission_repository_impl.dart';
import '../domain/usecases/get_current_user_usecase.dart';
import '../domain/usecases/get_questionnaires_usecase.dart';
import '../domain/usecases/get_submissions_usecase.dart';
import '../domain/usecases/login_usecase.dart';
import '../domain/usecases/logout_usecase.dart';
import '../domain/usecases/register_usecase.dart';
import '../domain/usecases/save_submission_usecase.dart';
import '../presentation/controllers/auth_controller.dart';
import '../presentation/controllers/home_controller.dart';
import '../presentation/controllers/profile_controller.dart';
import '../presentation/controllers/questionnaire_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LocalStorageService(GetStorage()), fenix: true);
    Get.lazyPut(() => LocationService(), fenix: true);

    Get.lazyPut(() => AuthRepositoryImpl(Get.find()), fenix: true);
    Get.lazyPut(() => QuestionnaireRepositoryImpl(), fenix: true);
    Get.lazyPut(() => SubmissionRepositoryImpl(Get.find()), fenix: true);

    Get.lazyPut(() => RegisterUseCase(Get.find<AuthRepositoryImpl>()), fenix: true);
    Get.lazyPut(() => LoginUseCase(Get.find<AuthRepositoryImpl>()), fenix: true);
    Get.lazyPut(() => LogoutUseCase(Get.find<AuthRepositoryImpl>()), fenix: true);
    Get.lazyPut(() => GetCurrentUserUseCase(Get.find<AuthRepositoryImpl>()), fenix: true);
    Get.lazyPut(
      () => GetQuestionnairesUseCase(Get.find<QuestionnaireRepositoryImpl>()),
      fenix: true,
    );
    Get.lazyPut(() => SaveSubmissionUseCase(Get.find<SubmissionRepositoryImpl>()), fenix: true);
    Get.lazyPut(() => GetSubmissionsUseCase(Get.find<SubmissionRepositoryImpl>()), fenix: true);

    Get.put(
      AuthController(
        registerUseCase: Get.find(),
        loginUseCase: Get.find(),
        logoutUseCase: Get.find(),
        getCurrentUserUseCase: Get.find(),
      ),
      permanent: true,
    );
    Get.put(HomeController(getQuestionnairesUseCase: Get.find()), permanent: true);
    Get.put(
      QuestionnaireController(
        saveSubmissionUseCase: Get.find(),
        getCurrentUserUseCase: Get.find(),
        locationService: Get.find(),
      ),
      permanent: true,
    );
    Get.put(
      ProfileController(
        getSubmissionsUseCase: Get.find(),
        getCurrentUserUseCase: Get.find(),
      ),
      permanent: true,
    );
  }
}
