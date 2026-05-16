import 'package:flutter/material.dart';

import '../models/user.dart';
import '../data/app_data.dart';

import 'admin_users_screen.dart';
import 'admin_assignments_screen.dart';
import 'admin_submissions_screen.dart';
import 'admin_analytics_screen.dart';
import 'settings_screen.dart';

class AdminHomeScreen extends StatefulWidget {

  final AppUser user;

  const AdminHomeScreen({

    super.key,

    required this.user,
  });

  @override
  State<AdminHomeScreen>
  createState() =>
      _AdminHomeScreenState();
}

class _AdminHomeScreenState
    extends State<AdminHomeScreen> {

  bool isDarkMode = false;

  int selectedIndex = 0;

  Widget getCurrentScreen() {

    switch (selectedIndex) {

      case 1:

        return AdminUsersScreen(
          isDarkMode: isDarkMode,
        );

      case 2:

        return AdminAssignmentsScreen(
          isDarkMode: isDarkMode,
        );

      case 3:

        return AdminSubmissionsScreen(
          isDarkMode: isDarkMode,
        );

      case 4:

        return AdminAnalyticsScreen(
          isDarkMode: isDarkMode,
        );

      default:

        return buildDashboard();
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      isDarkMode
          ? const Color(
          0xFF121212)
          : const Color(
          0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        isDarkMode
            ? Colors.black
            : Colors.indigo,

        elevation: 0,

        title: Text(

          selectedIndex == 0
              ? 'Admin Dashboard'
              : selectedIndex == 1
              ? 'Users'
              : selectedIndex == 2
              ? 'Assignments'
              : selectedIndex == 3
              ? 'Submissions'
              : 'Analytics',

          style: const TextStyle(
            color: Colors.white,
          ),
        ),

        actions: [

          GestureDetector(

            onTap: () async {

              final result =
              await Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                      SettingsScreen(

                        isDarkMode:
                        isDarkMode,

                        onThemeChanged:
                            (value) {

                          setState(() {
                            isDarkMode =
                                value;
                          });
                        },

                        user:
                        widget.user,
                      ),
                ),
              );

              if (result != null) {

                setState(() {
                  isDarkMode =
                      result;
                });
              }
            },

            child: Padding(

              padding:
              const EdgeInsets.only(
                  right: 12),

              child: Row(
                children: [

                  CircleAvatar(

                    radius: 18,

                    backgroundImage:
                    AssetImage(
                      widget.user
                          .profileImage,
                    ),
                  ),

                  const SizedBox(
                      width: 4),

                  const Icon(

                    Icons
                        .keyboard_arrow_down,

                    color:
                    Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      body: getCurrentScreen(),

      bottomNavigationBar:
      BottomNavigationBar(

        currentIndex:
        selectedIndex,

        onTap: (index) {

          setState(() {

            selectedIndex =
                index;
          });
        },

        backgroundColor:
        isDarkMode
            ? Colors.black
            : Colors.white,

        type:
        BottomNavigationBarType
            .fixed,

        selectedItemColor:
        Colors.indigo,

        unselectedItemColor:
        Colors.grey,

        showSelectedLabels:
        false,

        showUnselectedLabels:
        false,

        items: const [

          BottomNavigationBarItem(

            icon:
            Icon(Icons.home),

            label:
            'Home',
          ),

          BottomNavigationBarItem(

            icon:
            Icon(Icons.people),

            label:
            'Users',
          ),

          BottomNavigationBarItem(

            icon:
            Icon(Icons.assignment),

            label:
            'Assignments',
          ),

          BottomNavigationBarItem(

            icon:
            Icon(Icons.upload_file),

            label:
            'Submissions',
          ),

          BottomNavigationBarItem(

            icon:
            Icon(Icons.analytics),

            label:
            'Analytics',
          ),
        ],
      ),
    );
  }

  Widget buildDashboard() {

    final students = users.where(
          (u) => u.role == 'Student',
    ).length;

    final lecturers = users.where(
          (u) => u.role == 'Lecturer',
    ).length;

    final totalAssignments =
        assignments.length;

    final totalSubmissions =
        submissions.length;

    final gradedSubmissions =
        submissions.where(
              (s) => s.graded,
        ).length;

    final pendingSubmissions =
        submissions.where(
              (s) => !s.graded,
        ).length;

    return ListView(

      padding:
      const EdgeInsets.all(18),

      children: [

        /// PROFILE CARD
        Container(

          padding:
          const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),

          decoration: BoxDecoration(

            gradient: LinearGradient(

              colors:
              isDarkMode
                  ? [
                Colors.grey.shade900,
                Colors.grey.shade800,
              ]
                  : [
                Colors.indigo.shade700,
                Colors.indigo.shade400,
              ],
            ),

            borderRadius:
            BorderRadius.circular(
                22),
          ),

          child: Row(
            children: [

              CircleAvatar(

                radius: 32,

                backgroundImage:
                AssetImage(
                  widget.user
                      .profileImage,
                ),
              ),

              const SizedBox(
                  width: 16),

              Expanded(
                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

                  children: [

                    Text(

                      widget.user
                          .fullName,

                      style:
                      const TextStyle(

                        color:
                        Colors.white,

                        fontSize:
                        22,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(

                      'System Administrator',

                      style: TextStyle(

                        color:
                        Colors.white70,

                        fontSize:
                        14,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        /// FIRST ROW
        Row(
          children: [

            Expanded(
              child: buildStatCard(

                title:
                'Students',

                value:
                students
                    .toString(),

                icon:
                Icons.school,

                color:
                Colors.blue,
              ),
            ),

            const SizedBox(
                width: 12),

            Expanded(
              child: buildStatCard(

                title:
                'Lecturers',

                value:
                lecturers
                    .toString(),

                icon:
                Icons.person,

                color:
                Colors.indigo,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        /// SECOND ROW
        Row(
          children: [

            Expanded(
              child: buildStatCard(

                title:
                'Assignments',

                value:
                totalAssignments
                    .toString(),

                icon:
                Icons.assignment,

                color:
                Colors.orange,
              ),
            ),

            const SizedBox(
                width: 12),

            Expanded(
              child: buildStatCard(

                title:
                'Submissions',

                value:
                totalSubmissions
                    .toString(),

                icon:
                Icons.upload_file,

                color:
                Colors.green,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        /// THIRD ROW
        Row(
          children: [

            Expanded(
              child: buildStatCard(

                title:
                'Graded',

                value:
                gradedSubmissions
                    .toString(),

                icon:
                Icons.check_circle,

                color:
                Colors.teal,
              ),
            ),

            const SizedBox(
                width: 12),

            Expanded(
              child: buildStatCard(

                title:
                'Pending',

                value:
                pendingSubmissions
                    .toString(),

                icon:
                Icons.pending,

                color:
                Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildStatCard({

    required String title,

    required String value,

    required IconData icon,

    required Color color,
  }) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 10,
      ),

      decoration: BoxDecoration(

        color: color,

        borderRadius:
        BorderRadius.circular(
            16),
      ),

      child: Column(
        mainAxisSize:
        MainAxisSize.min,

        children: [

          Icon(
            icon,

            color:
            Colors.white,

            size: 22,
          ),

          const SizedBox(
              height: 6),

          Text(
            value,

            style:
            const TextStyle(

              color:
              Colors.white,

              fontSize:
              22,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
              height: 2),

          Text(
            title,

            style:
            const TextStyle(

              color:
              Colors.white,

              fontSize:
              14,

              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}