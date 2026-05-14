import 'package:flutter/material.dart';
import '../models/user.dart';
import '../data/app_data.dart';
import 'assignment_detail_screen.dart';
import 'student_settings_screen.dart';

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

  @override
  Widget build(BuildContext context) {

    final filteredAssignments = assignments
        .where(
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
    )
        .toList();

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

          /// SETTINGS / PROFILE BUTTON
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

                /// PROFILE PHOTO
                CircleAvatar(
                  radius: 38,

                  backgroundImage:
                  AssetImage(
                    widget.user
                        .profileImage,
                  ),
                ),

                const SizedBox(width: 18),

                /// STUDENT INFO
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
                        widget.user.regNumber,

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

          const SizedBox(height: 24),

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

              const SizedBox(width: 16),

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
              fontSize: 24,
              fontWeight:
              FontWeight.bold,

              color:
              isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 20),

          /// ASSIGNMENTS
          ...filteredAssignments
              .asMap()
              .entries
              .map((entry) {

            final assignment =
                entry.value;

            return Container(

              margin:
              const EdgeInsets.only(
                  bottom: 20),

              decoration: BoxDecoration(

                color:
                isDarkMode
                    ? Colors.grey.shade900
                    : Colors.white,

                borderRadius:
                BorderRadius.circular(
                    24),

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

                    /// TOP ROW
                    Row(
                      children: [

                        Container(

                          padding:
                          const EdgeInsets
                              .all(14),

                          decoration:
                          BoxDecoration(
                            color:
                            Colors.blue
                                .shade100,

                            borderRadius:
                            BorderRadius
                                .circular(
                                18),
                          ),

                          child: Icon(
                            Icons.assignment,

                            color:
                            Colors.blue
                                .shade700,

                            size: 30,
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

                                style:
                                TextStyle(
                                  fontSize: 20,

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
                                  height: 6),

                              Text(
                                assignment.course,

                                style:
                                TextStyle(
                                  color:
                                  isDarkMode
                                      ? Colors
                                      .white70
                                      : Colors
                                      .black54,

                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// DESCRIPTION
                    Container(

                      width:
                      double.infinity,

                      padding:
                      const EdgeInsets
                          .all(14),

                      decoration:
                      BoxDecoration(
                        color:
                        isDarkMode
                            ? Colors.black54
                            : Colors.blue
                            .shade50,

                        borderRadius:
                        BorderRadius.circular(
                            16),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          Row(
                            children: [

                              Icon(
                                Icons.info,

                                color:
                                Colors.blue
                                    .shade700,
                              ),

                              const SizedBox(
                                  width: 8),

                              Text(
                                'Description',

                                style:
                                TextStyle(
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
                            ],
                          ),

                          const SizedBox(
                              height: 10),

                          Text(
                            assignment
                                .description,

                            maxLines: 3,

                            overflow:
                            TextOverflow
                                .ellipsis,

                            style:
                            TextStyle(
                              color:
                              isDarkMode
                                  ? Colors
                                  .white70
                                  : Colors
                                  .black87,

                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// DUE DATE
                    Container(

                      width:
                      double.infinity,

                      padding:
                      const EdgeInsets
                          .all(14),

                      decoration:
                      BoxDecoration(
                        color:
                        Colors.orange
                            .shade100,

                        borderRadius:
                        BorderRadius.circular(
                            16),
                      ),

                      child: Row(
                        children: [

                          Icon(
                            Icons
                                .calendar_month,

                            color:
                            Colors.orange
                                .shade700,
                          ),

                          const SizedBox(
                              width: 10),

                          Expanded(
                            child: Text(
                              assignment
                                  .dueDate,

                              style:
                              TextStyle(
                                fontWeight:
                                FontWeight
                                    .bold,

                                color:
                                Colors.orange
                                    .shade900,
                              ),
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
                            vertical: 16,
                          ),

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                18),
                          ),
                        ),

                        onPressed: () {

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) =>
                                  AssignmentDetailScreen(

                                    assignment:
                                    assignment,

                                    user:
                                    widget.user,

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
                          'View Assignment',

                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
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