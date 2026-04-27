import 'package:flutter/material.dart';
import '../models/submission.dart';

class SubmissionDetailScreen extends StatelessWidget {
  final Submission submission;

  const SubmissionDetailScreen({
    super.key,
    required this.submission,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submission Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                Text(
                  submission.studentName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text('Reg Number: ${submission.regNumber}'),

                const SizedBox(height: 10),

                Text('Assignment: ${submission.assignmentTitle}'),

                const SizedBox(height: 10),

                Text('Date Submitted: ${submission.dateSubmitted}'),

                const SizedBox(height: 20),

                const Text(
                  'Answer:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Text(submission.answer),
              ],
            ),
          ),
        ),
      ),
    );
  }
}