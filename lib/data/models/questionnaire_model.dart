import 'question_model.dart';

class QuestionnaireModel {
  QuestionnaireModel({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });

  final String id;
  final String title;
  final String description;
  final List<QuestionModel> questions;
}
