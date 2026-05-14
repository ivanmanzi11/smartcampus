import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import '../models/user.dart';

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
        const EdgeInsets.all(20),

        children: [

          /// PROFILE CARD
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
              BorderRadius.circular(28),
            ),

            child: Row(
              children: [

                CircleAvatar(
  radius: 38,

  backgroundImage:
  AssetImage(
    widget.user.profileImage,
  ),
),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: const [

                      Text(
                        'SmartCampus User',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        'Academic Management System',

                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          /// ACCOUNT
          GestureDetector(

  onTap: () async{

    await Navigator.push(

  context,

  MaterialPageRoute(
    builder: (_) =>
        ProfileScreen(
          user: widget.user,
          isDarkMode: localDarkMode,
        ),
  ),
);

setState(() {});
  },

  child: buildSettingTile(
    icon: Icons.person,
    title: 'Account / Profile',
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

              color: localDarkMode
                  ? Colors.grey.shade900
                  : Colors.white,

              borderRadius:
              BorderRadius.circular(22),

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
          ),

          /// GRADES
          buildSettingTile(
            icon: Icons.grade,
            title: 'Grades',
            subtitle:
            'View academic grades',
          ),

          /// REPORTS
          buildSettingTile(
            icon: Icons.bar_chart,
            title: 'Reports',
            subtitle:
            'View reports and analytics',
          ),

          /// LOGOUT
          GestureDetector(

            onTap: () {

              Navigator.pushReplacement(
                context,

                MaterialPageRoute(
                  builder: (_) =>
                  const LoginScreen(),
                ),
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

                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.red,
                    size: 18,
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

        color: localDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        borderRadius:
        BorderRadius.circular(22),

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

        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 18,

          color:
          localDarkMode
              ? Colors.white70
              : Colors.black54,
        ),
      ),
    );
  }
}