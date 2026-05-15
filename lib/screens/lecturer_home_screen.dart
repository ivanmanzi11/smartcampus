import 'package:flutter/material.dart';
import '../models/user.dart';
import '../data/app_data.dart';
import 'create_assignment_screen.dart';
import 'submissions_screen.dart';
import 'login_screen.dart';
import 'settings_screen.dart';
import '../services/storage_service.dart';

class LecturerHomeScreen extends StatefulWidget {

  final AppUser user;

  const LecturerHomeScreen({
    super.key,
    required this.user,
  });

  @override
  State<LecturerHomeScreen> createState() =>
      _LecturerHomeScreenState();
}

class _LecturerHomeScreenState
    extends State<LecturerHomeScreen> {

  bool isDarkMode = false;

  String searchQuery = "";

  void refresh() {
    setState(() {});
  }

  Future<void> loadSavedData() async {

  /// LOAD ASSIGNMENTS
  final savedAssignments =

  await StorageService
      .loadAssignments();

  if (savedAssignments
      .isNotEmpty) {

    assignments.clear();

    assignments.addAll(
        savedAssignments);
  }

  /// LOAD SUBMISSIONS
  final savedSubmissions =

  await StorageService
      .loadSubmissions();

  if (savedSubmissions
      .isNotEmpty) {

    submissions.clear();

    submissions.addAll(
        savedSubmissions);
  }

  setState(() {});
}

  void deleteAssignment(int index) {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            'Delete Assignment',
          ),

          content: const Text(
            'Are you sure you want to delete this assignment?',
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                'Cancel',
              ),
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
                  assignments.removeAt(index);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  const SnackBar(
                    content: Text(
                      'Assignment deleted successfully',
                    ),
                  ),
                );
              },

              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {

  super.initState();

  loadSavedData();
}

  Widget build(BuildContext context) {

    final filteredAssignments =
    assignments.where(

          (assignment) =>

      assignment.title
          .toLowerCase()
          .contains(
        searchQuery.toLowerCase(),
      ) ||

          assignment.course
              .toLowerCase()
              .contains(
            searchQuery.toLowerCase(),
          ),
    ).toList();

    return Scaffold(

      backgroundColor:
      isDarkMode
          ? const Color(0xFF121212)
          : const Color(0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        isDarkMode
            ? Colors.black
            : Colors.blue,

        elevation: 0,

        title: const Text(
          'Lecturer Dashboard',

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        actions: [

          /// PROFILE SETTINGS BUTTON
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
                isDarkMode = value;
              });
            },

            user: widget.user,
          ),
    ),
  );

  if (result != null) {

    setState(() {
      isDarkMode = result;
    });
  }

  setState(() {});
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
    widget.user.profileImage,
  ),
),

                  const SizedBox(width: 4),

                  const Icon(
                    Icons.keyboard_arrow_down,

                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(18),

        children: [

          /// TOP PROFILE SECTION
          Container(

            padding:
            const EdgeInsets.all(20),

            decoration: BoxDecoration(

              gradient: LinearGradient(

                colors:
                isDarkMode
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
              BorderRadius.circular(26),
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

                    children: [

                      Text(
                        widget.user.fullName,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'Lecturer',

                        style: TextStyle(
                          color: Colors.white
                              .withOpacity(0.8),

                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// SEARCH BAR
          TextField(

            style: TextStyle(
              color:
              isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),

            decoration: InputDecoration(

              hintText:
              'Search assignments...',

              hintStyle: TextStyle(
                color:
                isDarkMode
                    ? Colors.white70
                    : Colors.black54,
              ),

              prefixIcon:
              const Icon(Icons.search),

              filled: true,

              fillColor:
              isDarkMode
                  ? Colors.grey.shade900
                  : Colors.white,

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18),

                borderSide:
                BorderSide.none,
              ),
            ),

            onChanged: (value) {

              setState(() {
                searchQuery = value;
              });
            },
          ),

          const SizedBox(height: 24),

          /// STATISTICS
          Row(
            children: [

              Expanded(
                child: buildStatCard(
                  title: 'Assignments',

                  value:
                  assignments.length
                      .toString(),

                  icon:
                  Icons.assignment,

                  color: Colors.blue,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: buildStatCard(
                  title: 'Submissions',

                  value:
                  submissions.length
                      .toString(),

                  icon:
                  Icons.upload_file,

                  color: Colors.indigo,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// ASSIGNMENTS
          ...filteredAssignments
              .asMap()
              .entries
              .map((entry) {

            int index = entry.key;

            final assignment =
                entry.value;

            final count =
                submissions.where(
                      (s) =>

                  s.assignmentTitle ==
                      assignment.title,
            ).length;

            return Container(

              margin:
              const EdgeInsets.only(
                  bottom: 18),

              decoration: BoxDecoration(

                color:
                isDarkMode
                    ? Colors.grey.shade900
                    : Colors.white,

                borderRadius:
                BorderRadius.circular(
                    22),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,

                    offset:
                    const Offset(0, 3),
                  ),
                ],
              ),

              child: Padding(

                padding:
                const EdgeInsets.all(18),

                child: Column(
                  children: [

                    Row(
                      children: [

                        CircleAvatar(
                          radius: 28,

                          backgroundColor:
                          Colors.blue.shade100,

                          child: Icon(
                            Icons.assignment,

                            color:
                            Colors.blue.shade700,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [

                              Text(
                                assignment.title,

                                style: TextStyle(
                                  fontSize: 18,

                                  fontWeight:
                                  FontWeight.bold,

                                  color:
                                  isDarkMode
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text(
                                assignment.course,

                                style: TextStyle(
                                  color:
                                  isDarkMode
                                      ? Colors.white70
                                      : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// DELETE BUTTON
                        IconButton(

                          onPressed: () {
                            deleteAssignment(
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
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// SUBMISSION COUNT
                    Container(

                      width:
                      double.infinity,

                      padding:
                      const EdgeInsets
                          .all(14),

                      decoration: BoxDecoration(

                        color:
                        isDarkMode
                            ? Colors.black54
                            : Colors.blue
                            .shade50,

                        borderRadius:
                        BorderRadius.circular(
                            16),
                      ),

                      child: Row(
                        children: [

                          Icon(
                            Icons.people,

                            color:
                            Colors.blue
                                .shade700,
                          ),

                          const SizedBox(width: 10),

                          Text(
                            '$count Submissions',

                            style: TextStyle(
                              fontWeight:
                              FontWeight.bold,

                              color:
                              isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// VIEW BUTTON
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
                            vertical: 15,
                          ),

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                16),
                          ),
                        ),

                        onPressed: () {

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) =>
                                  SubmissionsScreen(

                                    assignmentTitle:
                                    assignment.title,

                                    isDarkMode:
                                    isDarkMode,
                                  ),
                            ),
                          );
                        },

                        icon: const Icon(
                          Icons.visibility,
                        ),

                        label: const Text(
                          'View Submissions',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),

      floatingActionButton:
      FloatingActionButton.extended(

        backgroundColor:
        Colors.blue,

        foregroundColor:
        Colors.white,

        icon: const Icon(Icons.add),

        label:
        const Text('Assignment'),

        onPressed: () async {

          await Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) =>
                  CreateAssignmentScreen(
                    isDarkMode:
                    isDarkMode,
                  ),
            ),
          );

          refresh();
        },
      ),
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
      const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: color,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color: Colors.white,
            size: 30,
          ),

          const SizedBox(height: 12),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}