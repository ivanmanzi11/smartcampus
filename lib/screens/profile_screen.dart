import 'package:flutter/material.dart';
import '../models/user.dart';

class ProfileScreen extends StatefulWidget {

  final AppUser user;

  final bool isDarkMode;

  const ProfileScreen({
    super.key,
    required this.user,
    required this.isDarkMode,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  late TextEditingController
  nameController;

  late TextEditingController
  emailController;

  late TextEditingController
  phoneController;

  late TextEditingController
  passwordController;

  late String selectedImage;

  @override
  void initState() {

    super.initState();

    selectedImage =
    widget.user.profileImage;

    nameController =
        TextEditingController(
          text: widget.user.fullName,
        );

    emailController =
    TextEditingController(
      text: widget.user.email,
    );

phoneController =
    TextEditingController(
      text: widget.user.phoneNumber,
    );

    passwordController =
        TextEditingController(
          text: widget.user.password,
        );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      widget.isDarkMode
          ? const Color(0xFF121212)
          : const Color(0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        widget.isDarkMode
            ? Colors.black
            : Colors.blue,

        elevation: 0,

        title: const Text(
          'My Profile',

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
            const EdgeInsets.all(24),

            decoration: BoxDecoration(

              gradient: LinearGradient(
                colors:
                widget.isDarkMode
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
              BorderRadius.circular(30),
            ),

            child: Column(
              children: [

                Stack(
                  children: [

                    CircleAvatar(
                      radius: 55,

                      backgroundImage:
                      AssetImage(
                        selectedImage,
                      ),
                    ),

                    Positioned(
                      bottom: 0,
                      right: 0,

                      child:
                      GestureDetector(

                        onTap: () {
                          showImagePicker();
                        },

                        child: Container(

                          padding:
                          const EdgeInsets
                              .all(8),

                          decoration:
                          const BoxDecoration(
                            color:
                            Colors.white,

                            shape:
                            BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.edit,
                            color:
                            Colors.blue,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Text(
                  nameController.text,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  widget.user.role,

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          buildTextField(
            controller: nameController,
            label: 'Full Name',
            icon: Icons.person,
          ),

          const SizedBox(height: 18),

          /// REG NUMBER (READ ONLY)
          buildTextField(
            initialValue:
            widget.user.regNumber,

            label:
            'Registration Number',

            icon: Icons.badge,

            enabled: false,
          ),

          const SizedBox(height: 18),

          buildTextField(
            controller: emailController,
            label: 'Email',
            icon: Icons.email,
          ),

          const SizedBox(height: 18),

          buildTextField(
            controller: phoneController,
            label: 'Phone Number',
            icon: Icons.phone,
          ),

          const SizedBox(height: 18),

          buildTextField(
            controller:
            passwordController,

            label: 'Password',

            icon: Icons.lock,

            obscure: true,
          ),

          const SizedBox(height: 30),

          /// SAVE BUTTON
          SizedBox(

            width: double.infinity,

            child: ElevatedButton.icon(

              style:
              ElevatedButton.styleFrom(

                backgroundColor:
                Colors.blue,

                foregroundColor:
                Colors.white,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 18,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      18),
                ),
              ),

              onPressed: () {

                setState(() {

                  widget.user.fullName =
    nameController.text;

widget.user.password =
    passwordController.text;

widget.user.email =
    emailController.text;

widget.user.phoneNumber =
    phoneController.text;

widget.user.profileImage =
    selectedImage;
                });

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(

                  const SnackBar(
                    content: Text(
                      'Profile updated successfully',
                    ),
                  ),
                );
              },

              icon:
              const Icon(Icons.save),

              label: const Text(
                'Save Changes',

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
    );
  }

  Widget buildTextField({

    TextEditingController?
    controller,

    String? initialValue,

    required String label,

    required IconData icon,

    bool obscure = false,

    bool enabled = true,
  }) {

    return TextFormField(

      controller: controller,

      initialValue:
      controller == null
          ? initialValue
          : null,

      obscureText: obscure,

      enabled: enabled,

      style: TextStyle(
        color:
        widget.isDarkMode
            ? Colors.white
            : Colors.black,
      ),

      decoration: InputDecoration(

        labelText: label,

        labelStyle: TextStyle(
          color:
          widget.isDarkMode
              ? Colors.white70
              : Colors.black54,
        ),

        prefixIcon: Icon(
          icon,
          color: Colors.blue,
        ),

        filled: true,

        fillColor:
        widget.isDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),

          borderSide:
          BorderSide.none,
        ),
      ),
    );
  }

  void showImagePicker() {

    showModalBottomSheet(

      context: context,

      builder: (context) {

        return Container(

          padding:
          const EdgeInsets.all(20),

          child: Column(

            mainAxisSize:
            MainAxisSize.min,

            children: [

              const Text(
                'Choose Profile Photo',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Row(

                mainAxisAlignment:
                MainAxisAlignment
                    .spaceEvenly,

                children: [

                  buildImageOption(
                    'assets/profile.jpg',
                  ),

                  buildImageOption(
                    'assets/profile2.jpg',
                  ),

                  buildImageOption(
                    'assets/profile3.jpg',
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildImageOption(
      String imagePath) {

    return GestureDetector(

      onTap: () {

        setState(() {
          selectedImage =
              imagePath;
        });

        Navigator.pop(context);
      },

      child: CircleAvatar(
        radius: 35,

        backgroundImage:
        AssetImage(imagePath),
      ),
    );
  }
}