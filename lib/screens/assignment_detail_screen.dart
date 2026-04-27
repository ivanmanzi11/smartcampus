import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../models/user.dart';
import 'submission_screen.dart';

class AssignmentDetailScreen extends StatelessWidget {
  final Assignment assignment;
  final AppUser user;

  const AssignmentDetailScreen({
    super.key,
    required this.assignment,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignment Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              assignment.title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              assignment.course,
              style: const TextStyle(fontSize: 18, color: Colors.indigo),
            ),

            const SizedBox(height: 10),

            Text('Due Date: ${assignment.dueDate}'),

            const SizedBox(height: 20),

            Text(assignment.description),

            const SizedBox(height: 20),

            const Text(
              'Instructions:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Text(assignment.instructions),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Submit Assignment'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SubmissionScreen(
                        assignment: assignment,
                        user: user,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}