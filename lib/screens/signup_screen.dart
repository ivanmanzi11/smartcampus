import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/user.dart';
import '../services/storage_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final nameController =
  TextEditingController();

  final regController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  String selectedRole = 'Student';

  Future<void> signup() async {

    if (nameController.text.isEmpty ||
        regController.text.isEmpty ||
        passwordController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            'Please fill all fields',
          ),
        ),
      );

      return;
    }

    users.add(
      AppUser(
        fullName:
        nameController.text.trim(),

        regNumber:
        regController.text.trim(),

        password:
        passwordController.text.trim(),

        role: selectedRole,
      ),
    );

    /// SAVE USERS PERMANENTLY
    await StorageService.saveUsers(
        users);

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content: Text(
          'Account created successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  Widget buildTextField({
    required TextEditingController controller,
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

        fillColor: Colors.blue.shade50,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFFEFF4FB),

      appBar: AppBar(
        backgroundColor:
        Colors.transparent,

        elevation: 0,

        iconTheme: const IconThemeData(
          color: Colors.blue,
        ),
      ),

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
            child: SingleChildScrollView(

              padding:
              const EdgeInsets.all(24),

              child: Column(
                children: [

                  /// TOP ICON SECTION
                  Container(
                    padding:
                    const EdgeInsets.all(26),

                    decoration: BoxDecoration(

                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.shade700,
                          Colors.blue.shade400,
                        ],
                      ),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.person_add_alt_1,
                      size: 70,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// TITLE
                  const Text(
                    'Create Account',

                    style: TextStyle(
                      fontSize: 34,
                      fontWeight:
                      FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Join SmartCampus today',

                    style: TextStyle(
                      color:
                      Colors.grey.shade700,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// SIGNUP CARD
                  Container(
                    padding:
                    const EdgeInsets.all(28),

                    decoration: BoxDecoration(

                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          Colors.blue.shade50,
                        ],

                        begin: Alignment.topLeft,
                        end:
                        Alignment.bottomRight,
                      ),

                      borderRadius:
                      BorderRadius.circular(
                          32),

                      border: Border.all(
                        color:
                        Colors.blue.shade100,
                        width: 1.5,
                      ),

                      boxShadow: [

                        BoxShadow(
                          color: Colors.blue
                              .withOpacity(0.15),

                          blurRadius: 30,
                          spreadRadius: 3,

                          offset:
                          const Offset(0, 10),
                        ),

                        const BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,

                          offset:
                          Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        const Text(
                          'Sign Up',

                          style: TextStyle(
                            fontSize: 28,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Create your SmartCampus account.',

                          style: TextStyle(
                            color:
                            Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 28),

                        /// FULL NAME
                        buildTextField(
                          controller:
                          nameController,

                          label:
                          'Full Name',

                          icon:
                          Icons.person,
                        ),

                        const SizedBox(height: 20),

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

                          decoration: BoxDecoration(

                            color:
                            Colors.blue.shade50,

                            borderRadius:
                            BorderRadius.circular(
                                18),

                            border: Border.all(
                              color: Colors
                                  .blue.shade100,

                              width: 1.5,
                            ),
                          ),

                          child:
                          DropdownButtonHideUnderline(

                            child:
                            DropdownButton<String>(

                              value:
                              selectedRole,

                              isExpanded: true,

                              icon: const Icon(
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
                                FontWeight.w500,
                              ),

                              items: [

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

                        /// SIGNUP BUTTON
                        SizedBox(
                          width: double.infinity,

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

                            onPressed: signup,

                            icon: const Icon(
                              Icons.person_add,
                            ),

                            label: const Text(
                              'Create Account',

                              style: TextStyle(
                                fontSize: 16,
                                fontWeight:
                                FontWeight.bold,
                              ),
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