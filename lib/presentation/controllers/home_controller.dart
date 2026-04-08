import 'package:get/get.dart';

import '../../data/models/questionnaire_model.dart';
import '../../domain/usecases/get_questionnaires_usecase.dart';

class HomeController extends GetxController {
  HomeController({
    required GetQuestionnairesUseCase getQuestionnairesUseCase,
  }) : _getQuestionnairesUseCase = getQuestionnairesUseCase;

  final GetQuestionnairesUseCase _getQuestionnairesUseCase;

  final questionnaires = <QuestionnaireModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    questionnaires.assignAll(_getQuestionnairesUseCase());
  }
}
