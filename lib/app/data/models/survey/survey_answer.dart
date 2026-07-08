class SurveyAnswerModel {
  List<Ans> answers;
int survey_id;
  SurveyAnswerModel(this.survey_id,this.answers);

  Map<String, dynamic> toJson() {
    return {
      'survey_id': survey_id,
      'answers': answers.map((a) => a.toJson()).toList(),
    };
  }
}

class Ans {
  int question_id;
  
  dynamic answer; // can be int, String, rating value, or comment

  Ans(this.question_id, this.answer);

  Map<String, dynamic> toJson() {
    return {
      'question_id': question_id,
      'answer': answer,
    };
  }
}
