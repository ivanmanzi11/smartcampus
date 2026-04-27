import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../models/user.dart';
import '../models/submission.dart';
import '../data/app_data.dart';

class SubmissionScreen extends StatefulWidget {
  final Assignment assignment;
  final AppUser user;

  const SubmissionScreen({
    super.key,
    required this.assignment,
    required this.user,
  });

  @override
  State<SubmissionScreen> createState() => _SubmissionScreenState();
}

class _SubmissionScreenState extends State<SubmissionScreen> {
  final answerController = TextEditingController();

  void submitWork() {
    if (answerController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write your answer')),
      );
      return;
    }

    submissions.add(
      Submission(
        studentName: widget.user.fullName,
        regNumber: widget.user.regNumber,
        assignmentTitle: widget.assignment.title,
        answer: answerController.text.trim(),
        dateSubmitted: 'April 27, 2026',
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Assignment submitted successfully')),
    );

    Navigator.pop(context);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Assignment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              enabled: false,
              decoration: InputDecoration(
                labelText: widget.user.fullName,
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              enabled: false,
              decoration: InputDecoration(
                labelText: widget.assignment.title,
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: answerController,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: 'Your Answer',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitWork,
                child: const Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}