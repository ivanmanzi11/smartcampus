import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_screen.dart';
import 'student_profile_screen.dart';
import 'student_grades_screen.dart';
import 'student_analytics_screen.dart';

class StudentSettingsScreen
    extends StatefulWidget {

  final bool isDarkMode;

  final Function(bool)
  onThemeChanged;

  final AppUser user;

  const StudentSettingsScreen({
    super.key,

    required this.isDarkMode,

    required this.onThemeChanged,

    required this.user,
  });

  @override
  State<StudentSettingsScreen>
  createState() =>
      _StudentSettingsScreenState();
}

class _StudentSettingsScreenState
    extends State<StudentSettingsScreen> {

  late bool localDarkMode;

  @override
  void initState() {

    super.initState();

    localDarkMode =
        widget.isDarkMode;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      localDarkMode
          ? const Color(0xFF121212)
          : const Color(0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        localDarkMode
            ? Colors.black
            : Colors.blue,

        title: const Text(
          'Settings',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(20),

        children: [

          Container(

            padding:
            const EdgeInsets.all(20),

            decoration: BoxDecoration(

              gradient: LinearGradient(
                colors:
                localDarkMode
                    ? [
                  Colors.grey.shade900,
                  Colors.grey.shade800,
                ]
                    : [
                  Colors.blue.shade700,
                  Colors.blue.shade400,
                ],
              ),

              borderRadius:
              BorderRadius.circular(
                  28),
            ),

            child: Row(
              children: [

                CircleAvatar(
                  radius: 38,

                  backgroundImage:
                  AssetImage(
                    widget.user
                        .profileImage,
                  ),
                ),

                const SizedBox(width: 18),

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

                          fontSize: 22,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                          height: 6),

                      const Text(
                        'Student Account',

                        style: TextStyle(
                          color:
                          Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          GestureDetector(

            onTap: () async {

              await Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                      StudentProfileScreen(
                        user:
                        widget.user,

                        isDarkMode:
                        localDarkMode,
                      ),
                ),
              );

              setState(() {});
            },

            child: buildTile(
              icon: Icons.person,

              title:
              'Account / Profile',

              subtitle:
              'Manage account information',
            ),
          ),

          buildDarkModeTile(),

          GestureDetector(

  onTap: () {

    Navigator.push(

      context,

      MaterialPageRoute(
        builder: (_) =>
            StudentGradesScreen(

              user: widget.user,

              isDarkMode:
              localDarkMode,
            ),
      ),
    );
  },

  child: buildTile(

    icon: Icons.grade,

    title: 'Grades',

    subtitle:
    'View academic grades',
  ),
),

          GestureDetector(

  onTap: () {

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) =>
            StudentAnalyticsScreen(

              user: widget.user,

              isDarkMode:
              localDarkMode,
            ),
      ),
    );
  },

  child: buildTile(

    icon: Icons.analytics,

    title: 'Analytics',

    subtitle:
    'View performance analytics',
  ),
),

          buildLogoutTile(),
        ],
      ),
    );
  }

  Widget buildTile({

    required IconData icon,
    required String title,
    required String subtitle,
  }) {

    return Container(

      margin:
      const EdgeInsets.only(
          bottom: 16),

      decoration: BoxDecoration(

        color:
        localDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        borderRadius:
        BorderRadius.circular(
            22),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),

      child: ListTile(

        leading: CircleAvatar(

          backgroundColor:
          Colors.blue.shade100,

          child: Icon(
            icon,
            color: Colors.blue,
          ),
        ),

        title: Text(
          title,

          style: TextStyle(
            fontWeight:
            FontWeight.bold,

            color:
            localDarkMode
                ? Colors.white
                : Colors.black,
          ),
        ),

        subtitle: Text(
          subtitle,

          style: TextStyle(
            color:
            localDarkMode
                ? Colors.white70
                : Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget buildDarkModeTile() {

    return Container(

      margin:
      const EdgeInsets.only(
          bottom: 16),

      decoration: BoxDecoration(

        color:
        localDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        borderRadius:
        BorderRadius.circular(
            22),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),

      child: SwitchListTile(

        value: localDarkMode,

        onChanged: (value) {

          setState(() {
            localDarkMode = value;
          });

          widget.onThemeChanged(
              value);

          Navigator.pop(
            context,
            value,
          );
        },

        secondary: const Icon(
          Icons.dark_mode,
          color: Colors.blue,
        ),

        title: Text(
          'Dark Mode',

          style: TextStyle(
            fontWeight:
            FontWeight.bold,

            color:
            localDarkMode
                ? Colors.white
                : Colors.black,
          ),
        ),

        subtitle: Text(
          'Change app appearance',

          style: TextStyle(
            color:
            localDarkMode
                ? Colors.white70
                : Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget buildLogoutTile() {

  return GestureDetector(

    onTap: () {

      showDialog(

        context: context,

        builder: (context) {

          return AlertDialog(

            backgroundColor:
            localDarkMode
                ? Colors.grey.shade900
                : Colors.white,

            title: Text(

              'Logout',

              style: TextStyle(

                color:
                localDarkMode
                    ? Colors.white
                    : Colors.black,
              ),
            ),

            content: Text(

              'Are you sure you want to logout?',

              style: TextStyle(

                color:
                localDarkMode
                    ? Colors.white70
                    : Colors.black87,
              ),
            ),

            actions: [

              TextButton(

                onPressed: () {

                  Navigator.pop(
                      context);
                },

                child: const Text(
                    'Cancel'),
              ),

              ElevatedButton(

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.red,

                  foregroundColor:
                  Colors.white,
                ),

                onPressed: () {

                  Navigator.pushReplacement(

                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                      const LoginScreen(),
                    ),
                  );
                },

                child:
                const Text(
                    'Confirm'),
              ),
            ],
          );
        },
      );
    },

    child: Container(

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color:
        Colors.red.shade100,

        borderRadius:
        BorderRadius.circular(
            22),
      ),

      child: Row(
        children: [

          const Icon(
            Icons.logout,
            color: Colors.red,
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Text(
              'Logout',

              style: TextStyle(
                fontSize: 17,
                fontWeight:
                FontWeight.bold,

                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
}