import 'package:flutter/material.dart';
import '../data/app_data.dart';
import 'submission_detail_screen.dart';

class SubmissionsScreen extends StatelessWidget {
  final String assignmentTitle;

  const SubmissionsScreen({
    super.key,
    required this.assignmentTitle,
  });

  @override
  Widget build(BuildContext context) {
    final filteredSubmissions = submissions
        .where((submission) => submission.assignmentTitle == assignmentTitle)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Submissions'),
      ),
      body: filteredSubmissions.isEmpty
          ? const Center(child: Text('No submissions yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredSubmissions.length,
              itemBuilder: (context, index) {
                final submission = filteredSubmissions[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    title: Text(submission.studentName),
                    subtitle: Text(
                      '${submission.regNumber}\n${submission.answer}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SubmissionDetailScreen(
                            submission: submission,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}