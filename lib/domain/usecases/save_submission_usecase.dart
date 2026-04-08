import '../../data/models/submission_model.dart';
import '../repositories/submission_repository.dart';

class SaveSubmissionUseCase {
  SaveSubmissionUseCase(this._repository);
  final SubmissionRepository _repository;

  Future<void> call(SubmissionModel submission) => _repository.saveSubmission(submission);
}
