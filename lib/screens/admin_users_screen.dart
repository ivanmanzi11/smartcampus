import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/user.dart';

class AdminUsersScreen
    extends StatefulWidget {

  final bool isDarkMode;

  const AdminUsersScreen({

    super.key,

    required this.isDarkMode,
  });

  @override
  State<AdminUsersScreen>
  createState() =>
      _AdminUsersScreenState();
}

class _AdminUsersScreenState
    extends State<AdminUsersScreen> {

  void deleteUser(
      int index) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
          widget.isDarkMode
              ? Colors.grey.shade900
              : Colors.white,

          title: Text(

            'Delete User',

            style: TextStyle(

              color:
              widget.isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          content: Text(

            'Are you sure you want to delete this user?',

            style: TextStyle(

              color:
              widget.isDarkMode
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

                setState(() {

                  users.removeAt(
                      index);
                });

                Navigator.pop(
                    context);

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(

                  const SnackBar(

                    content: Text(
                      'User deleted successfully',
                    ),
                  ),
                );
              },

              child:
              const Text(
                  'Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final isDarkMode =
        widget.isDarkMode;

    return Scaffold(

      backgroundColor:
      isDarkMode
          ? const Color(
          0xFF121212)
          : const Color(
          0xFFF4F7FC),


      body: ListView.builder(

        padding:
        const EdgeInsets.all(18),

        itemCount:
        users.length,

        itemBuilder:
            (context, index) {

          final user =
          users[index];

          Color roleColor =
          Colors.blue;

          if (
          user.role ==
              'Lecturer'
          ) {

            roleColor =
                Colors.indigo;
          }

          if (
          user.role ==
              'Admin'
          ) {

            roleColor =
                Colors.deepPurple;
          }

          return Container(

            margin:
            const EdgeInsets.only(
                bottom: 16),

            padding:
            const EdgeInsets.all(
                14),

            decoration:
            BoxDecoration(

              color:
              isDarkMode
                  ? Colors
                  .grey
                  .shade900
                  : Colors.white,

              borderRadius:
              BorderRadius.circular(
                  20),

              boxShadow: const [

                BoxShadow(
                  color:
                  Colors.black12,

                  blurRadius: 6,
                ),
              ],
            ),

            child: Row(
              children: [

                CircleAvatar(

                  radius: 26,

                  backgroundImage:
                  AssetImage(
                    user.profileImage,
                  ),
                ),

                const SizedBox(
                    width: 14),

                Expanded(
                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      Text(

                        user.fullName,

                        style:
                        TextStyle(

                          fontSize:
                          16,

                          fontWeight:
                          FontWeight
                              .bold,

                          color:
                          isDarkMode
                              ? Colors
                              .white
                              : Colors
                              .black,
                        ),
                      ),

                      const SizedBox(
                          height: 4),

                      Text(

                        user.regNumber,

                        style:
                        TextStyle(

                          fontSize:
                          13,

                          color:
                          isDarkMode
                              ? Colors
                              .white70
                              : Colors
                              .black54,
                        ),
                      ),
                    ],
                  ),
                ),

                /// ROLE
                Container(

                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration:
                  BoxDecoration(

                    color:
                    roleColor
                        .withOpacity(
                        0.15),

                    borderRadius:
                    BorderRadius
                        .circular(
                        12),
                  ),

                  child: Text(

                    user.role,

                    style:
                    TextStyle(

                      color:
                      roleColor,

                      fontWeight:
                      FontWeight
                          .bold,

                      fontSize:
                      12,
                    ),
                  ),
                ),

                const SizedBox(
                    width: 10),

                /// DELETE
                IconButton(

                  onPressed: () {
                    deleteUser(
                        index);
                  },

                  icon: Container(

                    padding:
                    const EdgeInsets
                        .all(8),

                    decoration:
                    BoxDecoration(

                      color:
                      Colors.red
                          .shade100,

                      borderRadius:
                      BorderRadius
                          .circular(
                          12),
                    ),

                    child: const Icon(

                      Icons.delete,

                      color:
                      Colors.red,

                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}