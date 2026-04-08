import '../../data/models/questionnaire_model.dart';
import '../repositories/questionnaire_repository.dart';

class GetQuestionnairesUseCase {
  GetQuestionnairesUseCase(this._repository);
  final QuestionnaireRepository _repository;

  List<QuestionnaireModel> call() => _repository.getQuestionnaires();
}
