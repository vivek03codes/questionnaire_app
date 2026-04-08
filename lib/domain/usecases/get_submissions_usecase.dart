import '../../data/models/submission_model.dart';
import '../repositories/submission_repository.dart';

class GetSubmissionsUseCase {
  GetSubmissionsUseCase(this._repository);
  final SubmissionRepository _repository;

  List<SubmissionModel> call() => _repository.getSubmissions();
}
