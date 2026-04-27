import 'package:flutter/material.dart';
import '../models/user.dart';
import '../data/app_data.dart';
import 'assignment_detail_screen.dart';
import 'login_screen.dart';

class StudentHomeScreen extends StatelessWidget {
  final AppUser user;

  const StudentHomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: assignments.length,
        itemBuilder: (context, index) {
          final assignment = assignments[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              title: Text(
                assignment.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${assignment.course}\nDue: ${assignment.dueDate}',
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AssignmentDetailScreen(
                      assignment: assignment,
                      user: user,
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