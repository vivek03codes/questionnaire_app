import 'package:get/get.dart';

import '../../core/app_routes.dart';
import '../../data/datasources/location_service.dart';
import '../../data/models/questionnaire_model.dart';
import '../../data/models/submission_model.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/save_submission_usecase.dart';
import 'profile_controller.dart';

class QuestionnaireController extends GetxController {
  QuestionnaireController({
    required SaveSubmissionUseCase saveSubmissionUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
    required LocationService locationService,
  })  : _saveSubmissionUseCase = saveSubmissionUseCase,
        _getCurrentUserUseCase = getCurrentUserUseCase,
        _locationService = locationService;

  final SaveSubmissionUseCase _saveSubmissionUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final LocationService _locationService;

  final selectedAnswers = <String, String>{}.obs;
  final isSubmitting = false.obs;

  Future<void> submit(QuestionnaireModel questionnaire) async {
    if (selectedAnswers.length != questionnaire.questions.length) {
      Get.snackbar('Validation', 'Please answer all questions before submitting');
      return;
    }

    final user = _getCurrentUserUseCase();
    if (user == null) {
      Get.snackbar('Session Expired', 'Please login again');
      Get.offAllNamed(AppRoutes.login);
      return;
    }

    isSubmitting.value = true;
    final (lat, lon) = await _locationService.currentLatLong();
    await _saveSubmissionUseCase(
      SubmissionModel(
        userPhone: user.phone,
        questionnaireId: questionnaire.id,
        questionnaireTitle: questionnaire.title,
        answers: Map<String, String>.from(selectedAnswers),
        submittedAtIso: DateTime.now().toIso8601String(),
        latitude: lat,
        longitude: lon,
      ),
    );
    isSubmitting.value = false;
    selectedAnswers.clear();
    Get.find<ProfileController>().refreshData();
    Get.snackbar('Success', 'Questionnaire submitted');
    Get.offAllNamed(AppRoutes.home);
  }
}
