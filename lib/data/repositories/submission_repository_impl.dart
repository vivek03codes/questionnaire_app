import '../../domain/repositories/submission_repository.dart';
import '../datasources/local_storage_service.dart';
import '../models/submission_model.dart';

class SubmissionRepositoryImpl implements SubmissionRepository {
  SubmissionRepositoryImpl(this._storage);
  final LocalStorageService _storage;

  @override
  List<SubmissionModel> getSubmissions() => _storage.getSubmissions();

  @override
  Future<void> saveSubmission(SubmissionModel submission) async {
    final submissions = _storage.getSubmissions();
    submissions.add(submission);
    await _storage.saveSubmissions(submissions);
  }
}
