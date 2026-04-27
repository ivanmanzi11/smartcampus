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
    description: 'Design a multi-screen Flutter interface.',
    dueDate: 'May 10, 2026',
    instructions: 'Create clean screens using Scaffold, AppBar, Column, Row, Cards, and Buttons.',
  ),
  Assignment(
    title: 'Navigation Practice',
    course: 'Mobile Application Systems',
    description: 'Practice moving between screens using Navigator.',
    dueDate: 'May 15, 2026',
    instructions: 'Use Navigator.push and Navigator.pop to move between screens.',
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