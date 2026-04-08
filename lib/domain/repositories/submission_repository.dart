import '../../data/models/submission_model.dart';

abstract class SubmissionRepository {
  Future<void> saveSubmission(SubmissionModel submission);
  List<SubmissionModel> getSubmissions();
}
