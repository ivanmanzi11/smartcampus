class Assignment {

  final String title;

  final String course;

  final String description;

  final String dueDate;

  final String instructions;

  /// QUESTIONS
  final List<Map<String, dynamic>>
  questions;

  /// TOTAL MARKS
  final int totalMarks;

  Assignment({

    required this.title,

    required this.course,

    required this.description,

    required this.dueDate,

    required this.instructions,

    required this.questions,

    required this.totalMarks,
  });

  /// CONVERT TO JSON
  Map<String, dynamic> toJson() {

    return {

      "title":
      title,

      "course":
      course,

      "description":
      description,

      "dueDate":
      dueDate,

      "instructions":
      instructions,

      "questions":
      questions,

      "totalMarks":
      totalMarks,
    };
  }

  /// CREATE FROM JSON
  factory Assignment.fromJson(
      Map<String, dynamic> json) {

    return Assignment(

      title:
      json["title"],

      course:
      json["course"],

      description:
      json["description"],

      dueDate:
      json["dueDate"],

      instructions:
      json["instructions"],

      questions:
      List<Map<String, dynamic>>
          .from(
        json["questions"],
      ),

      totalMarks:
      json["totalMarks"],
    );
  }
}