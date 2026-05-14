import '../models/user.dart';
import '../models/assignment.dart';
import '../models/submission.dart';

List<AppUser> users = [
  AppUser(
    fullName: 'Ivan Manzi',
    regNumber: '223004392',
    password: '1234',
    role: 'Student',
  ),
  AppUser(
    fullName: 'Lecturer Demo',
    regNumber: 'LECT001',
    password: '1234',
    role: 'Lecturer',
  ),
];

List<Assignment> assignments = [

  Assignment(
    title: 'Flutter UI Design',

    course: 'Mobile Application Systems',

    description:
    'Design a multi-screen Flutter interface.',

    dueDate: 'May 10, 2026',

    instructions:
    'Create clean screens using Scaffold, AppBar, Column, Row, Cards, and Buttons.',

    questions: [

      {
        "type": "Open",

        "question":
        "Explain the importance of Flutter widgets.",

        "marks": "10",

        "optionA": "",
        "optionB": "",
        "optionC": "",
        "optionD": "",
      },

      {
        "type": "MCQ",

        "question":
        "Which language is used in Flutter?",

        "marks": "5",

        "optionA": "Java",
        "optionB": "Python",
        "optionC": "Dart",
        "optionD": "C++",
      },
    ],
  ),

  Assignment(
    title: 'Navigation Practice',

    course: 'Mobile Application Systems',

    description:
    'Practice moving between screens using Navigator.',

    dueDate: 'May 15, 2026',

    instructions:
    'Use Navigator.push and Navigator.pop to move between screens.',

    questions: [

      {
        "type": "Open",

        "question":
        "Explain how Navigator.push works.",

        "marks": "10",

        "optionA": "",
        "optionB": "",
        "optionC": "",
        "optionD": "",
      },

      {
        "type": "MCQ",

        "question":
        "Which widget is used for scrolling lists?",

        "marks": "5",

        "optionA": "Container",
        "optionB": "ListView",
        "optionC": "Text",
        "optionD": "Padding",
      },
    ],
  ),
];

List<Submission> submissions = [
  Submission(
    studentName: 'Ivan Manzi',
    regNumber: '223004392',
    assignmentTitle: 'Flutter UI Design',
    answer: 'I created a Flutter application with multiple screens and role-based navigation.',
    dateSubmitted: 'April 27, 2026',
  ),
];