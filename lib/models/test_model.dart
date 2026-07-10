enum QuestionType { multipleChoice, trueFalse }

class Test {
  final String id;
  final String subjectId;
  final String titleAr;
  final String titleEn;
  final String descriptionAr;
  final String descriptionEn;
  final List<Question> questions;
  final int duration; // in minutes
  final int passingScore;
  final DateTime createdAt;

  Test({
    required this.id,
    required this.subjectId,
    required this.titleAr,
    required this.titleEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.questions,
    required this.duration,
    required this.passingScore,
    required this.createdAt,
  });

  factory Test.fromJson(Map<String, dynamic> json) {
    return Test(
      id: json['id'] as String,
      subjectId: json['subjectId'] as String,
      titleAr: json['titleAr'] as String,
      titleEn: json['titleEn'] as String,
      descriptionAr: json['descriptionAr'] as String,
      descriptionEn: json['descriptionEn'] as String,
      questions: (json['questions'] as List)
          .map((q) => Question.fromJson(q as Map<String, dynamic>))
          .toList(),
      duration: json['duration'] as int,
      passingScore: json['passingScore'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subjectId': subjectId,
      'titleAr': titleAr,
      'titleEn': titleEn,
      'descriptionAr': descriptionAr,
      'descriptionEn': descriptionEn,
      'questions': questions.map((q) => q.toJson()).toList(),
      'duration': duration,
      'passingScore': passingScore,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class Question {
  final String id;
  final QuestionType type;
  final String questionAr;
  final String questionEn;
  final List<String> options; // For multiple choice
  final int correctAnswerIndex;
  final String explanation;
  final int points;

  Question({
    required this.id,
    required this.type,
    required this.questionAr,
    required this.questionEn,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
    required this.points,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as String,
      type: QuestionType.values[json['type'] as int],
      questionAr: json['questionAr'] as String,
      questionEn: json['questionEn'] as String,
      options: List<String>.from(json['options'] as List),
      correctAnswerIndex: json['correctAnswerIndex'] as int,
      explanation: json['explanation'] as String,
      points: json['points'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.index,
      'questionAr': questionAr,
      'questionEn': questionEn,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'explanation': explanation,
      'points': points,
    };
  }
}

class TestResult {
  final String id;
  final String uid;
  final String testId;
  final int score;
  final int totalPoints;
  final List<int> selectedAnswers;
  final DateTime completedAt;
  final int timeSpent; // in seconds

  TestResult({
    required this.id,
    required this.uid,
    required this.testId,
    required this.score,
    required this.totalPoints,
    required this.selectedAnswers,
    required this.completedAt,
    required this.timeSpent,
  });

  int get percentage => ((score / totalPoints) * 100).toInt();

  bool get passed => percentage >= 60;

  factory TestResult.fromJson(Map<String, dynamic> json) {
    return TestResult(
      id: json['id'] as String,
      uid: json['uid'] as String,
      testId: json['testId'] as String,
      score: json['score'] as int,
      totalPoints: json['totalPoints'] as int,
      selectedAnswers: List<int>.from(json['selectedAnswers'] as List),
      completedAt: DateTime.parse(json['completedAt'] as String),
      timeSpent: json['timeSpent'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uid': uid,
      'testId': testId,
      'score': score,
      'totalPoints': totalPoints,
      'selectedAnswers': selectedAnswers,
      'completedAt': completedAt.toIso8601String(),
      'timeSpent': timeSpent,
    };
  }
}
