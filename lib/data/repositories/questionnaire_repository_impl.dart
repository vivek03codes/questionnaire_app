import '../../domain/repositories/questionnaire_repository.dart';
import '../models/question_model.dart';
import '../models/questionnaire_model.dart';

class QuestionnaireRepositoryImpl implements QuestionnaireRepository {
  @override
  List<QuestionnaireModel> getQuestionnaires() {
    return [
      QuestionnaireModel(
        id: 'q1',
        title: 'Customer Satisfaction Survey',
        description: 'Share your experience in 5 quick answers.',
        questions: [
          QuestionModel(
            id: 'q1_1',
            text: 'How satisfied are you with our service?',
            options: ['Very satisfied', 'Satisfied', 'Neutral', 'Dissatisfied'],
          ),
          QuestionModel(
            id: 'q1_2',
            text: 'How easy was it to use the app?',
            options: ['Very easy', 'Easy', 'Average', 'Difficult'],
          ),
          QuestionModel(
            id: 'q1_3',
            text: 'How likely are you to recommend us?',
            options: ['Very likely', 'Likely', 'Unlikely'],
          ),
          QuestionModel(
            id: 'q1_4',
            text: 'Rate support response time.',
            options: ['Excellent', 'Good', 'Average', 'Poor'],
          ),
          QuestionModel(
            id: 'q1_5',
            text: 'How would you rate overall quality?',
            options: ['Excellent', 'Good', 'Average', 'Poor'],
          ),
        ],
      ),
      QuestionnaireModel(
        id: 'q2',
        title: 'Product Feedback Form',
        description: 'Help us improve product experience.',
        questions: [
          QuestionModel(
            id: 'q2_1',
            text: 'How useful is the product?',
            options: ['Very useful', 'Useful', 'Not useful'],
          ),
          QuestionModel(
            id: 'q2_2',
            text: 'How often do you use it?',
            options: ['Daily', 'Weekly', 'Monthly'],
          ),
          QuestionModel(
            id: 'q2_3',
            text: 'Is the design clear?',
            options: ['Very clear', 'Clear', 'Needs improvement'],
          ),
          QuestionModel(
            id: 'q2_4',
            text: 'How stable is the app?',
            options: ['Very stable', 'Stable', 'Unstable'],
          ),
          QuestionModel(
            id: 'q2_5',
            text: 'Would you continue using this app?',
            options: ['Definitely', 'Maybe', 'No'],
          ),
        ],
      ),
    ];
  }
}
