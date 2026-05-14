class Assignment {

  final String title;
  final String course;
  final String description;
  final String dueDate;
  final String instructions;

  /// ADD THIS
  final List<Map<String, dynamic>> questions;

  Assignment({
    required this.title,
    required this.course,
    required this.description,
    required this.dueDate,
    required this.instructions,

    /// ADD THIS
    required this.questions,
  });
}