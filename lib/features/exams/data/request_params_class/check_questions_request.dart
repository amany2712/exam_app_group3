import 'package:json_annotation/json_annotation.dart';

part 'check_questions_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CheckQuestionsRequest {
  final List<QuestionAnswerRequest> answers;
  final int time;

  CheckQuestionsRequest({
    required this.answers,
    required this.time,
  });

  factory CheckQuestionsRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckQuestionsRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CheckQuestionsRequestToJson(this);
}

@JsonSerializable()
class QuestionAnswerRequest {
  final String questionId;
  final String correct;

  QuestionAnswerRequest({
    required this.questionId,
    required this.correct,
  });

  factory QuestionAnswerRequest.fromJson(Map<String, dynamic> json) =>
      _$QuestionAnswerRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$QuestionAnswerRequestToJson(this);
}