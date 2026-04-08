import 'package:get_storage/get_storage.dart';

import '../models/models.dart';

class LocalStorageService {
  LocalStorageService(this._box);

  final GetStorage _box;

  static const _usersKey = 'users';
  static const _currentUserKey = 'current_user';
  static const _submissionsKey = 'submissions';

  List<UserModel> getUsers() {
    final raw = _box.read<List<dynamic>>(_usersKey) ?? [];
    return raw.map((e) => UserModel.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  }

  Future<void> saveUsers(List<UserModel> users) async {
    await _box.write(_usersKey, users.map((e) => e.toJson()).toList());
  }

  UserModel? getCurrentUser() {
    final raw = _box.read(_currentUserKey);
    if (raw == null) return null;
    return UserModel.fromJson(Map<String, dynamic>.from(raw as Map));
  }

  Future<void> saveCurrentUser(UserModel user) async {
    await _box.write(_currentUserKey, user.toJson());
  }

  Future<void> clearCurrentUser() async {
    await _box.remove(_currentUserKey);
  }

  List<SubmissionModel> getSubmissions() {
    final raw = _box.read<List<dynamic>>(_submissionsKey) ?? [];
    return raw
        .map((e) => SubmissionModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> saveSubmissions(List<SubmissionModel> submissions) async {
    await _box.write(_submissionsKey, submissions.map((e) => e.toJson()).toList());
  }
}
