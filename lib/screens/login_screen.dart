import 'package:flutter/material.dart';

import '../data/app_data.dart';

import '../services/storage_service.dart';

import 'signup_screen.dart';

import 'student_home_screen.dart';

import 'lecturer_home_screen.dart';

import 'admin_home_screen.dart';

import '../models/user.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final regController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  String selectedRole = 'Student';

  /// UPDATED LOGIN METHOD
  Future<void> login() async {

    final reg =
    regController.text.trim();

    final password =
    passwordController.text.trim();

    /// LOAD SAVED USERS
    List<AppUser> savedUsers =
    await StorageService.loadUsers();

    /// FIRST APP RUN
    /// FIRST RUN
if (savedUsers.isEmpty) {

  savedUsers = users;

  await StorageService.saveUsers(users);
}

/// ENSURE ADMIN EXISTS
bool adminExists = savedUsers.any(

      (u) =>

  u.regNumber == 'ADMIN001',
);

if (!adminExists) {

  savedUsers.add(

    AppUser(

      fullName: 'System Admin',

      regNumber: 'ADMIN001',

      password: '1234',

      role: 'Admin',
    ),
  );

  await StorageService.saveUsers(
      savedUsers);
}

    final foundUser =
    savedUsers.where((user) {

      return user.regNumber ==
          reg &&

          user.password ==
              password &&

          user.role ==
              selectedRole;

    }).toList();

    if (foundUser.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            'Invalid login details',
          ),
        ),
      );

      return;
    }

    /// STUDENT
    if (selectedRole == 'Student') {

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (_) =>
              StudentHomeScreen(
                user:
                foundUser.first,
              ),
        ),
      );
    }

    /// LECTURER
    else if (
    selectedRole ==
        'Lecturer'
    ) {

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (_) =>
              LecturerHomeScreen(
                user:
                foundUser.first,
              ),
        ),
      );
    }

    /// ADMIN
    else {

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (_) =>
              AdminHomeScreen(
                user:
                foundUser.first,
              ),
        ),
      );
    }
  }

  Widget buildTextField({

    required TextEditingController
    controller,

    required String label,

    required IconData icon,

    bool obscure = false,
  }) {

    return TextField(

      controller: controller,

      obscureText: obscure,

      decoration: InputDecoration(

        labelText: label,

        prefixIcon: Icon(
          icon,
          color: Colors.blue,
        ),

        filled: true,

        fillColor:
        Colors.blue.shade50,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),

          borderSide:
          BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFEFF4FB),

      body: Stack(

        children: [

          /// TOP RIGHT BLUE CIRCLE
          Positioned(
            top: -120,
            right: -80,

            child: Container(
              width: 260,
              height: 260,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color:
                Colors.blue.withOpacity(0.15),
              ),
            ),
          ),

          /// BOTTOM LEFT INDIGO CIRCLE
          Positioned(
            bottom: -120,
            left: -80,

            child: Container(
              width: 260,
              height: 260,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color:
                Colors.indigo.withOpacity(0.12),
              ),
            ),
          ),

          /// MAIN CONTENT
          Center(
            child:
            SingleChildScrollView(

              padding:
              const EdgeInsets.all(24),

              child: Column(
                children: [

                  /// TOP ICON SECTION
                  Container(

                    padding:
                    const EdgeInsets.all(26),

                    decoration:
                    BoxDecoration(

                      gradient:
                      LinearGradient(
                        colors: [
                          Colors.blue
                              .shade700,

                          Colors.blue
                              .shade400,
                        ],
                      ),

                      shape:
                      BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.school,

                      size: 70,

                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// TITLE
                  const Text(
                    'SmartCampus',

                    style: TextStyle(
                      fontSize: 34,

                      fontWeight:
                      FontWeight.bold,

                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Academic Management System',

                    style: TextStyle(
                      color:
                      Colors.grey.shade700,

                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// LOGIN CARD
                  Container(

                    padding:
                    const EdgeInsets.all(28),

                    decoration:
                    BoxDecoration(

                      gradient:
                      LinearGradient(
                        colors: [
                          Colors.white,
                          Colors.blue
                              .shade50,
                        ],

                        begin:
                        Alignment.topLeft,

                        end:
                        Alignment
                            .bottomRight,
                      ),

                      borderRadius:
                      BorderRadius.circular(
                          32),

                      border: Border.all(
                        color:
                        Colors.blue
                            .shade100,

                        width: 1.5,
                      ),

                      boxShadow: [

                        BoxShadow(
                          color: Colors.blue
                              .withOpacity(0.15),

                          blurRadius: 30,

                          spreadRadius: 3,

                          offset:
                          const Offset(
                              0,
                              10),
                        ),

                        const BoxShadow(
                          color:
                          Colors.black12,

                          blurRadius: 10,

                          offset:
                          Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                      children: [

                        const Text(
                          'Login',

                          style: TextStyle(
                            fontSize: 28,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Welcome back! Please login to continue.',

                          style: TextStyle(
                            color:
                            Colors.grey
                                .shade600,
                          ),
                        ),

                        const SizedBox(height: 28),

                        /// REG NUMBER
                        buildTextField(

                          controller:
                          regController,

                          label:
                          'Registration Number',

                          icon:
                          Icons.badge,
                        ),

                        const SizedBox(height: 20),

                        /// PASSWORD
                        buildTextField(

                          controller:
                          passwordController,

                          label:
                          'Password',

                          icon:
                          Icons.lock,

                          obscure: true,
                        ),

                        const SizedBox(height: 20),

                        /// ROLE DROPDOWN
                        Container(

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),

                          decoration:
                          BoxDecoration(

                            color:
                            Colors.blue
                                .shade50,

                            borderRadius:
                            BorderRadius.circular(
                                18),

                            border: Border.all(
                              color: Colors
                                  .blue
                                  .shade100,

                              width: 1.5,
                            ),
                          ),

                          child:
                          DropdownButtonHideUnderline(

                            child:
                            DropdownButton<String>(

                              value:
                              selectedRole,

                              isExpanded:
                              true,

                              icon:
                              const Icon(
                                Icons
                                    .keyboard_arrow_down_rounded,

                                color:
                                Colors.blue,

                                size: 30,
                              ),

                              style:
                              const TextStyle(
                                color:
                                Colors.black,

                                fontSize: 16,

                                fontWeight:
                                FontWeight
                                    .w500,
                              ),

                              items: [

                                /// STUDENT
                                DropdownMenuItem(

                                  value:
                                  'Student',

                                  child: Row(
                                    children: [

                                      Container(

                                        padding:
                                        const EdgeInsets
                                            .all(8),

                                        decoration:
                                        BoxDecoration(
                                          color: Colors
                                              .blue
                                              .shade100,

                                          borderRadius:
                                          BorderRadius
                                              .circular(
                                              10),
                                        ),

                                        child: Icon(
                                          Icons
                                              .school,

                                          color: Colors
                                              .blue
                                              .shade700,

                                          size: 20,
                                        ),
                                      ),

                                      const SizedBox(
                                          width: 14),

                                      const Text(
                                          'Student'),
                                    ],
                                  ),
                                ),

                                /// LECTURER
                                DropdownMenuItem(

                                  value:
                                  'Lecturer',

                                  child: Row(
                                    children: [

                                      Container(

                                        padding:
                                        const EdgeInsets
                                            .all(8),

                                        decoration:
                                        BoxDecoration(
                                          color: Colors
                                              .indigo
                                              .shade100,

                                          borderRadius:
                                          BorderRadius
                                              .circular(
                                              10),
                                        ),

                                        child: Icon(
                                          Icons.person,

                                          color: Colors
                                              .indigo
                                              .shade700,

                                          size: 20,
                                        ),
                                      ),

                                      const SizedBox(
                                          width: 14),

                                      const Text(
                                          'Lecturer'),
                                    ],
                                  ),
                                ),

                                /// ADMIN
                                DropdownMenuItem(

                                  value:
                                  'Admin',

                                  child: Row(
                                    children: [

                                      Container(

                                        padding:
                                        const EdgeInsets
                                            .all(8),

                                        decoration:
                                        BoxDecoration(
                                          color: Colors
                                              .deepPurple
                                              .shade100,

                                          borderRadius:
                                          BorderRadius
                                              .circular(
                                              10),
                                        ),

                                        child: Icon(
                                          Icons.admin_panel_settings,

                                          color: Colors
                                              .deepPurple
                                              .shade700,

                                          size: 20,
                                        ),
                                      ),

                                      const SizedBox(
                                          width: 14),

                                      const Text(
                                          'Admin'),
                                    ],
                                  ),
                                ),
                              ],

                              onChanged: (value) {

                                setState(() {

                                  selectedRole =
                                  value!;
                                });
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        /// LOGIN BUTTON
                        SizedBox(

                          width:
                          double.infinity,

                          child:
                          ElevatedButton.icon(

                            style:
                            ElevatedButton
                                .styleFrom(

                              backgroundColor:
                              Colors.blue,

                              foregroundColor:
                              Colors.white,

                              padding:
                              const EdgeInsets
                                  .symmetric(
                                vertical: 18,
                              ),

                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    18),
                              ),
                            ),

                            onPressed:
                            login,

                            icon:
                            const Icon(
                              Icons.login,
                            ),

                            label:
                            const Text(
                              'Login',

                              style: TextStyle(
                                fontSize: 16,

                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        /// SIGNUP BUTTON
                        Center(

                          child:
                          TextButton.icon(

                            onPressed: () {

                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (_) =>
                                  const SignupScreen(),
                                ),
                              );
                            },

                            icon:
                            const Icon(
                              Icons.person_add,
                            ),

                            label:
                            const Text(
                              'Do not have an account? Sign up',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}