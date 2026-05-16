import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'profile_screen.dart';

import '../models/user.dart';

import 'lecturer_grades_screen.dart';
import 'lecturer_analytics_screen.dart';

class SettingsScreen extends StatefulWidget {

  final bool isDarkMode;

  final Function(bool)
  onThemeChanged;

  final AppUser user;

  const SettingsScreen({
    super.key,

    required this.isDarkMode,

    required this.onThemeChanged,

    required this.user,
  });

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {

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

        elevation: 0,

        title: const Text(
          'Settings',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(18),

        children: [

          /// PROFILE CARD
          Container(

            padding:
            const EdgeInsets.all(14),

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
              BorderRadius.circular(22),
            ),

            child: Row(
              children: [

                CircleAvatar(
                  radius: 30,

                  backgroundImage:
                  AssetImage(
                    widget.user.profileImage,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        widget.user.fullName,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        'Lecturer',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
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

          const SizedBox(height: 24),

          /// ACCOUNT
          GestureDetector(

            onTap: () async {

              await Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                      ProfileScreen(

                        user:
                        widget.user,

                        isDarkMode:
                        localDarkMode,
                      ),
                ),
              );

              setState(() {});
            },

            child: buildSettingTile(

              icon: Icons.person,

              title:
              'Account / Profile',

              subtitle:
              'Manage account information',
            ),
          ),

          /// DARK MODE
          Container(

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
                  20),

              boxShadow: const [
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
                  localDarkMode =
                      value;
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

                  fontSize: 16,

                  color:
                  localDarkMode
                      ? Colors.white
                      : Colors.black,
                ),
              ),

              subtitle: Text(
                'Change app appearance',

                style: TextStyle(

                  fontSize: 13,

                  color:
                  localDarkMode
                      ? Colors.white70
                      : Colors.black54,
                ),
              ),
            ),
          ),

          /// GRADES
          GestureDetector(

            onTap: () {

              Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                      LecturerGradesScreen(

                        isDarkMode:
                        localDarkMode,
                      ),
                ),
              );
            },

            child: buildSettingTile(

              icon: Icons.grade,

              title: 'Grades',

              subtitle:
              'View grading performance',
            ),
          ),

          /// ANALYTICS
          GestureDetector(

            onTap: () {

              Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                      LecturerAnalyticsScreen(

                        isDarkMode:
                        localDarkMode,
                      ),
                ),
              );
            },

            child: buildSettingTile(

              icon: Icons.bar_chart,

              title: 'Analytics',

              subtitle:
              'View reports and analytics',
            ),
          ),

          /// LOGOUT
          GestureDetector(

            onTap: () {

              showDialog(

                context: context,

                builder: (context) {

                  return AlertDialog(

                    title: const Text(
                      'Logout',
                    ),

                    content: const Text(
                      'Are you sure you want to logout?',
                    ),

                    actions: [

                      /// CANCEL BUTTON
                      TextButton(

                        onPressed: () {

                          Navigator.pop(
                              context);
                        },

                        child: const Text(
                          'Cancel',
                        ),
                      ),

                      /// LOGOUT BUTTON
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

                        child: const Text(
                          'Logout',
                        ),
                      ),
                    ],
                  );
                },
              );
            },

            child: Container(

              padding:
              const EdgeInsets.all(14),

              decoration: BoxDecoration(

                color:
                Colors.red.shade100,

                borderRadius:
                BorderRadius.circular(
                    20),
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
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,

                        color: Colors.red,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.red,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSettingTile({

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
        BorderRadius.circular(20),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),

      child: ListTile(

        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 2,
        ),

        leading: CircleAvatar(

          radius: 22,

          backgroundColor:
          Colors.blue.shade100,

          child: Icon(
            icon,
            color: Colors.blue,
            size: 20,
          ),
        ),

        title: Text(
          title,

          style: TextStyle(
            fontWeight:
            FontWeight.bold,

            fontSize: 16,

            color:
            localDarkMode
                ? Colors.white
                : Colors.black,
          ),
        ),

        subtitle: Text(
          subtitle,

          style: TextStyle(

            fontSize: 13,

            color:
            localDarkMode
                ? Colors.white70
                : Colors.black54,
          ),
        ),

        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,

          color:
          localDarkMode
              ? Colors.white70
              : Colors.black54,
        ),
      ),
    );
  }
}