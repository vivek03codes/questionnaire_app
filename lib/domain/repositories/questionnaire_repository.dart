import '../../data/models/questionnaire_model.dart';

abstract class QuestionnaireRepository {
  List<QuestionnaireModel> getQuestionnaires();
}
