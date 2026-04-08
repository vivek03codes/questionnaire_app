import 'package:get/get.dart';

import '../../data/models/submission_model.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/get_submissions_usecase.dart';

class ProfileController extends GetxController {
  ProfileController({
    required GetSubmissionsUseCase getSubmissionsUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
  })  : _getSubmissionsUseCase = getSubmissionsUseCase,
        _getCurrentUserUseCase = getCurrentUserUseCase;

  final GetSubmissionsUseCase _getSubmissionsUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  final submissions = <SubmissionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    refreshData();
  }

  void refreshData() {
    final user = _getCurrentUserUseCase();
    if (user == null) {
      submissions.clear();
      return;
    }

    final allSubmissions = _getSubmissionsUseCase();
    submissions.assignAll(
      allSubmissions.where((submission) => submission.userPhone == user.phone),
    );
  }
}
