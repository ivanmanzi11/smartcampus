import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../models/user.dart';
import 'submission_screen.dart';

class AssignmentDetailScreen extends StatelessWidget {

  final Assignment assignment;
  final AppUser user;

  /// RECEIVE DARK MODE FROM PREVIOUS SCREEN
  final bool isDarkMode;

  const AssignmentDetailScreen({
    super.key,
    required this.assignment,
    required this.user,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: isDarkMode
          ? const Color(0xFF121212)
          : const Color(0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        isDarkMode ? Colors.black : Colors.blue,

        elevation: 0,

        title: const Text(
          'Assignment Details',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          /// HEADER CARD
          Container(
            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(

              gradient: LinearGradient(
                colors: isDarkMode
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

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  assignment.title,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    const Icon(
                      Icons.book,
                      color: Colors.white70,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      assignment.course,

                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [

                    const Icon(
                      Icons.calendar_month,
                      color: Colors.white70,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      assignment.dueDate,

                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// DESCRIPTION
          buildSectionCard(
            isDarkMode: isDarkMode,

            title: 'Assignment Description',

            icon: Icons.description,

            child: Text(
              assignment.description,

              style: TextStyle(
                fontSize: 16,
                height: 1.5,

                color: isDarkMode
                    ? Colors.white70
                    : Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// INSTRUCTIONS
          buildSectionCard(
            isDarkMode: isDarkMode,

            title: 'Instructions',

            icon: Icons.info,

            child: Text(

              /// SHOW LECTURER INSTRUCTIONS
              assignment.instructions,

              style: TextStyle(
                fontSize: 16,
                height: 1.5,

                color: isDarkMode
                    ? Colors.white70
                    : Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 24),

          /// QUESTIONS TITLE
          Text(
            'Questions',

            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,

              color: isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 18),

          /// DYNAMIC QUESTIONS
          ...assignment.questions
              .asMap()
              .entries
              .map((entry) {

            int index = entry.key;

            var question = entry.value;

            return Container(
              margin:
              const EdgeInsets.only(
                  bottom: 20),

              padding:
              const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: isDarkMode
                    ? Colors.grey.shade900
                    : Colors.white,

                borderRadius:
                BorderRadius.circular(24),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// QUESTION HEADER
                  Row(
                    children: [

                      CircleAvatar(
                        backgroundColor:
                        Colors.blue.shade100,

                        child: Text(
                          '${index + 1}',

                          style: TextStyle(
                            color:
                            Colors.blue.shade700,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          question["question"],

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,

                            color: isDarkMode
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  /// MARKS
                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,

                      borderRadius:
                      BorderRadius.circular(
                          14),
                    ),

                    child: Text(
                      '${question["marks"]} Marks',

                      style: TextStyle(
                        color: Colors.orange
                            .shade900,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// MCQ DISPLAY
                  if (question["type"] ==
                      'MCQ') ...[

                    buildOption(
                      isDarkMode,
                      question["optionA"],
                    ),

                    buildOption(
                      isDarkMode,
                      question["optionB"],
                    ),

                    buildOption(
                      isDarkMode,
                      question["optionC"],
                    ),

                    buildOption(
                      isDarkMode,
                      question["optionD"],
                    ),
                  ],

                  /// OPEN QUESTION DISPLAY
                  if (question["type"] ==
                      'Open') ...[

                    TextField(
                      maxLines: 5,

                      style: TextStyle(
                        color: isDarkMode
                            ? Colors.white
                            : Colors.black,
                      ),

                      decoration: InputDecoration(
                        hintText:
                        'Write your answer here...',

                        hintStyle: TextStyle(
                          color: isDarkMode
                              ? Colors.white70
                              : Colors.black54,
                        ),

                        filled: true,

                        fillColor: isDarkMode
                            ? Colors.black54
                            : Colors.blue.shade50,

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius
                              .circular(18),

                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          }),

          const SizedBox(height: 20),

          /// SUBMIT BUTTON
          SizedBox(
            width: double.infinity,

            child: ElevatedButton.icon(

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,

                foregroundColor: Colors.white,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 18,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(18),
                ),
              ),

              onPressed: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
    SubmissionScreen(
      assignment: assignment,
      user: user,

      /// ADD THIS
      isDarkMode: isDarkMode,
    ),
                  ),
                );
              },

              icon: const Icon(Icons.upload),

              label: const Text(
                'Submit Assignment',

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget buildSectionCard({
    required bool isDarkMode,
    required String title,
    required IconData icon,
    required Widget child,
  }) {

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: isDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        borderRadius:
        BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Icon(
                icon,
                color: Colors.blue,
              ),

              const SizedBox(width: 10),

              Text(
                title,

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,

                  color: isDarkMode
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          child,
        ],
      ),
    );
  }

  Widget buildOption(
      bool isDarkMode,
      String option,
      ) {

    return Container(
      margin:
      const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: isDarkMode
            ? Colors.black54
            : Colors.blue.shade50,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Row(
        children: [

          Icon(
            Icons.radio_button_unchecked,
            color: Colors.blue.shade700,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              option,

              style: TextStyle(
                color: isDarkMode
                    ? Colors.white70
                    : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}