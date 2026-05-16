class Submission {

  final String studentName;

  final String regNumber;

  final String assignmentTitle;

  /// ANSWERS PER QUESTION
  List<Map<String, dynamic>>
  answers;

  final String dateSubmitted;

  /// MARKS PER QUESTION
  List<int> questionMarks;

  /// TOTAL SCORE
  int totalMarks;

  /// FEEDBACK
  String feedback;

  /// GRADED STATUS
  bool graded;

  Submission({

    required this.studentName,

    required this.regNumber,

    required this.assignmentTitle,

    required this.answers,

    required this.dateSubmitted,

    this.questionMarks = const [],

    this.totalMarks = 0,

    this.feedback = '',

    this.graded = false,
  });

  /// TO JSON
  Map<String, dynamic> toJson() {

    return {

      "studentName":
      studentName,

      "regNumber":
      regNumber,

      "assignmentTitle":
      assignmentTitle,

      "answers":
      answers,

      "dateSubmitted":
      dateSubmitted,

      "questionMarks":
      questionMarks,

      "totalMarks":
      totalMarks,

      "feedback":
      feedback,

      "graded":
      graded,
    };
  }

  /// FROM JSON
  factory Submission.fromJson(
      Map<String, dynamic> json) {

    return Submission(

      studentName:
      json["studentName"],

      regNumber:
      json["regNumber"],

      assignmentTitle:
      json["assignmentTitle"],

      answers:
      List<Map<String, dynamic>>
          .from(
        json["answers"],
      ),

      dateSubmitted:
      json["dateSubmitted"],

      questionMarks:
      List<int>.from(
        json["questionMarks"],
      ),

      totalMarks:
      json["totalMarks"],

      feedback:
      json["feedback"],

      graded:
      json["graded"],
    );
  }
}