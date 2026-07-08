class Survey {
  int id;
  String title;
  String? description;
  int isActive;
  String createdAt;
  String updatedAt;
  List<SurveyQuestion> questions;

  Survey({
    required this.id,
    required this.title,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.questions,
  });

  factory Survey.fromJson(Map<String, dynamic> json) {
    return Survey(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      isActive: json['is_active'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      questions: (json['questions'] as List<dynamic>)
          .map((q) => SurveyQuestion.fromJson(q as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SurveyQuestion {
  int id;
  int surveyId;
  String questionText;
  int type; // 0=rating, 1=poll, 2=comment
  String createdAt;
  String updatedAt;
  List<SurveyOption> options;

  SurveyQuestion({
    required this.id,
    required this.surveyId,
    required this.questionText,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    required this.options,
  });

  factory SurveyQuestion.fromJson(Map<String, dynamic> json) {
    return SurveyQuestion(
      id: json['id'] as int,
      surveyId: json['survey_id'] as int,
      questionText: json['question_text'] as String,
      type: json['type'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      options: (json['options'] as List<dynamic>)
          .map((o) => SurveyOption.fromJson(o as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SurveyOption {
  int id;
  int questionId;
  String text;
  String createdAt;
  String updatedAt;

  SurveyOption({
    required this.id,
    required this.questionId,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SurveyOption.fromJson(Map<String, dynamic> json) {
    return SurveyOption(
      id: json['id'] as int,
      questionId: json['question_id'] as int,
      text: json['text'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }
}
