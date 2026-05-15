import 'package:flutter/material.dart';

import '../models/user.dart';
import '../data/app_data.dart';

import 'assignment_detail_screen.dart';
import 'student_settings_screen.dart';

import '../services/storage_service.dart';

class StudentHomeScreen extends StatefulWidget {

  final AppUser user;

  const StudentHomeScreen({
    super.key,
    required this.user,
  });

  @override
  State<StudentHomeScreen> createState() =>
      _StudentHomeScreenState();
}

class _StudentHomeScreenState
    extends State<StudentHomeScreen> {

  bool isDarkMode = false;

  String searchQuery = "";

  /// HIDDEN COMPLETED ASSIGNMENTS
  List<String> hiddenAssignments = [];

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

  @override
  void initState() {

    super.initState();

    loadSavedData();
  }

  @override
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
          'Student Dashboard',

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        actions: [

          /// PROFILE BUTTON
          Padding(

            padding:
            const EdgeInsets.only(
                right: 14),

            child: GestureDetector(

              onTap: () async {

                final result =
                await Navigator.push(

                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        StudentSettingsScreen(

                          user:
                          widget.user,

                          isDarkMode:
                          isDarkMode,

                          onThemeChanged:
                              (value) {

                            setState(() {
                              isDarkMode =
                                  value;
                            });
                          },
                        ),
                  ),
                );

                if (result != null) {

                  setState(() {
                    isDarkMode =
                        result;
                  });
                }

                setState(() {});
              },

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

                  const SizedBox(width: 6),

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

          /// PROFILE HEADER
          Container(

            padding:
            const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 14,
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
                  Colors.blue.shade700,
                  Colors.blue.shade400,
                ],
              ),

              borderRadius:
              BorderRadius.circular(
                  22),
            ),

            child: Row(
              children: [

                CircleAvatar(
                  radius: 30,

                  backgroundImage:
                  AssetImage(
                    widget.user
                        .profileImage,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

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

                      Text(
                        widget.user.regNumber,

                        style: TextStyle(
                          color:
                          Colors.white
                              .withOpacity(
                              0.8),

                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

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
                BorderRadius.circular(
                    18),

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

          const SizedBox(height: 20),

          /// STATISTICS CARDS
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

              const SizedBox(width: 14),

              Expanded(
                child: buildStatCard(
                  title: 'Pending',

                  value:
                  assignments.length
                      .toString(),

                  icon:
                  Icons.pending_actions,

                  color: Colors.indigo,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// TITLE
          Text(
            'Available Assignments',

            style: TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,

              color:
              isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 18),

          /// ASSIGNMENT LIST
          ...filteredAssignments
              .asMap()
              .entries
              .map((entry) {

            final assignment =
                entry.value;

            /// CHECK IF SUBMITTED
            final isSubmitted =
            submissions.any(

                  (submission) {

                return submission
                    .regNumber ==
                    widget.user
                        .regNumber &&

                    submission
                        .assignmentTitle ==
                        assignment.title;
              },
            );

            /// HIDE DELETED
            if (hiddenAssignments
                .contains(
              assignment.title,
            )) {

              return const SizedBox();
            }

            return Container(

              margin:
              const EdgeInsets.only(
                  bottom: 16),

              padding:
              const EdgeInsets.all(16),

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

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  /// TOP ROW
                  Row(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      /// ICON
                      Container(

                        padding:
                        const EdgeInsets
                            .all(12),

                        decoration:
                        BoxDecoration(

                          color:
                          Colors.blue
                              .shade100,

                          borderRadius:
                          BorderRadius
                              .circular(
                              16),
                        ),

                        child: Icon(
                          Icons.assignment,

                          color:
                          Colors.blue
                              .shade700,

                          size: 24,
                        ),
                      ),

                      const SizedBox(
                          width: 14),

                      /// TITLE + COURSE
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
                              assignment.course,

                              style: TextStyle(
                                color:
                                isDarkMode
                                    ? Colors
                                    .white70
                                    : Colors
                                    .black54,

                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// SUBMITTED
                      isSubmitted

                          ? Row(
                        mainAxisSize:
                        MainAxisSize
                            .min,

                        children: [

                          /// DONE BUTTON
                          Container(

                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal:
                              12,
                              vertical:
                              10,
                            ),

                            decoration:
                            BoxDecoration(

                              color:
                              Colors.green,

                              borderRadius:
                              BorderRadius.circular(
                                  14),
                            ),

                            child:
                            const Row(
                              children: [

                                Icon(
                                  Icons
                                      .check,
                                  color:
                                  Colors
                                      .white,
                                  size:
                                  18,
                                ),

                                SizedBox(
                                    width:
                                    6),

                                Text(
                                  'Done',

                                  style:
                                  TextStyle(
                                    color:
                                    Colors.white,

                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                              width: 8),

                          /// DELETE BUTTON
                          GestureDetector(

                            onTap: () {

  showDialog(

    context: context,

    builder: (context) {

      return AlertDialog(

        title: const Text(
          'Delete Assignment',
        ),

        content: const Text(
          'Are you sure you want to remove this completed assignment from your dashboard?',
        ),

        actions: [

          /// CANCEL
          TextButton(

            onPressed: () {

              Navigator.pop(
                  context);
            },

            child: const Text(
              'Cancel',
            ),
          ),

          /// DELETE
          ElevatedButton(

            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              Colors.red,
            ),

            onPressed: () {

              setState(() {

                hiddenAssignments
                    .add(
                  assignment.title,
                );
              });

              Navigator.pop(
                  context);
            },

            child: const Text(
              'Delete',
            ),
          ),
        ],
      );
    },
  );
},

                            child:
                            Container(

                              padding:
                              const EdgeInsets
                                  .all(
                                  10),

                              decoration:
                              BoxDecoration(

                                color:
                                Colors
                                    .red
                                    .shade100,

                                borderRadius:
                                BorderRadius.circular(
                                    14),
                              ),

                              child:
                              Icon(
                                Icons
                                    .delete,

                                color:
                                Colors
                                    .red
                                    .shade700,

                                size:
                                20,
                              ),
                            ),
                          ),
                        ],
                      )

                          : ElevatedButton(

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
                            horizontal:
                            14,
                            vertical:
                            10,
                          ),

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                14),
                          ),
                        ),

                        onPressed: () {

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder:
                                  (_) =>
                                  AssignmentDetailScreen(

                                    assignment:
                                    assignment,

                                    user:
                                    widget
                                        .user,

                                    isDarkMode:
                                    isDarkMode,
                                  ),
                            ),
                          );
                        },

                        child:
                        const Text(
                          'View',

                          style:
                          TextStyle(
                            fontWeight:
                            FontWeight.bold,

                            fontSize:
                            13,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  /// DESCRIPTION
                  Text(
                    assignment.description,

                    maxLines: 2,

                    overflow:
                    TextOverflow
                        .ellipsis,

                    style: TextStyle(
                      color:
                      isDarkMode
                          ? Colors.white70
                          : Colors.black87,

                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// DEADLINE
                  Container(

                    padding:
                    const EdgeInsets
                        .symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),

                    decoration:
                    BoxDecoration(

                      color:
                      Colors.orange
                          .shade100,

                      borderRadius:
                      BorderRadius
                          .circular(
                          14),
                    ),

                    child: Row(
                      mainAxisSize:
                      MainAxisSize.min,

                      children: [

                        Icon(
                          Icons
                              .calendar_month,

                          color:
                          Colors.orange
                              .shade700,

                          size: 18,
                        ),

                        const SizedBox(
                            width: 8),

                        Text(
                          assignment.dueDate,

                          style:
                          TextStyle(
                            fontWeight:
                            FontWeight.bold,

                            color:
                            Colors.orange
                                .shade900,

                            fontSize:
                            13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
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

            color: Colors.white,

            size: 22,
          ),

          const SizedBox(height: 6),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 22,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 14,

              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}