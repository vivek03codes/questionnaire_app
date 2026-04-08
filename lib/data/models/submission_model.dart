class SubmissionModel {
  SubmissionModel({
    required this.userPhone,
    required this.questionnaireId,
    required this.questionnaireTitle,
    required this.answers,
    required this.submittedAtIso,
    required this.latitude,
    required this.longitude,
  });

  final String userPhone;
  final String questionnaireId;
  final String questionnaireTitle;
  final Map<String, String> answers;
  final String submittedAtIso;
  final double latitude;
  final double longitude;

  DateTime get submittedAt => DateTime.parse(submittedAtIso);

  Map<String, dynamic> toJson() => {
        'userPhone': userPhone,
        'questionnaireId': questionnaireId,
        'questionnaireTitle': questionnaireTitle,
        'answers': answers,
        'submittedAtIso': submittedAtIso,
        'latitude': latitude,
        'longitude': longitude,
      };

  factory SubmissionModel.fromJson(Map<String, dynamic> json) {
    return SubmissionModel(
      userPhone: (json['userPhone'] as String?) ?? '',
      questionnaireId: json['questionnaireId'] as String,
      questionnaireTitle: json['questionnaireTitle'] as String,
      answers: Map<String, String>.from(json['answers'] as Map),
      submittedAtIso: json['submittedAtIso'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
