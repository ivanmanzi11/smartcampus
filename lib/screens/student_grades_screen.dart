import 'package:flutter/material.dart';

import '../models/user.dart';
import '../models/assignment.dart';

import '../data/app_data.dart';

class StudentGradesScreen
    extends StatelessWidget {

  final AppUser user;

  final bool isDarkMode;

  const StudentGradesScreen({
    super.key,
    required this.user,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {

    final studentSubmissions =
    submissions.where((submission) {

      return submission.regNumber ==
          user.regNumber;

    }).toList();

    /// AVERAGE PERCENTAGE
    double averagePercentage = 0;

    if (studentSubmissions
        .isNotEmpty) {

      double total = 0;

      for (var submission
      in studentSubmissions) {

        final assignment =
        assignments.firstWhere(

              (a) =>

          a.title ==
              submission
                  .assignmentTitle,
        );

        double percentage =

            (
                submission.totalMarks /
                    assignment.totalMarks
            ) * 100;

        total += percentage;
      }

      averagePercentage =
          total /
              studentSubmissions
                  .length;
    }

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
          'My Grades',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(20),

        children: [

          /// TOP CARD
          Container(

            padding:
            const EdgeInsets.all(24),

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
              BorderRadius.circular(28),
            ),

            child: Column(
              children: [

                CircleAvatar(
                  radius: 40,

                  backgroundImage:
                  AssetImage(
                    user.profileImage,
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  user.fullName,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  user.regNumber,

                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 24),

                Container(

                  padding:
                  const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color:
                    Colors.white
                        .withOpacity(0.15),

                    borderRadius:
                    BorderRadius.circular(
                        20),
                  ),

                  child: Column(
                    children: [

                      const Text(
                        'Average Percentage',

                        style: TextStyle(
                          color:
                          Colors.white70,

                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '${averagePercentage.toStringAsFixed(1)}%',

                        style:
                        const TextStyle(
                          color:
                          Colors.white,

                          fontSize: 38,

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

          const SizedBox(height: 28),

          /// TITLE
          Text(
            'Graded Assignments',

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

          /// SUBMISSIONS
          ...studentSubmissions.map(
                  (submission) {

                final assignment =
                assignments.firstWhere(

                      (a) =>

                  a.title ==
                      submission
                          .assignmentTitle,
                );

                double percentage =

                    (
                        submission.totalMarks /
                            assignment.totalMarks
                    ) * 100;

                bool passed =
                    percentage >= 50;

                return Container(

                  margin:
                  const EdgeInsets.only(
                      bottom: 20),

                  padding:
                  const EdgeInsets.all(20),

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
                        color:
                        Colors.black12,

                        blurRadius: 6,
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      /// TITLE ROW
                      Row(
                        children: [

                          Expanded(
                            child: Text(
                              submission
                                  .assignmentTitle,

                              style:
                              TextStyle(
                                fontSize:
                                22,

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
                          ),

                          Container(

                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal:
                              14,

                              vertical: 8,
                            ),

                            decoration:
                            BoxDecoration(

                              color:
                              passed
                                  ? Colors
                                  .green
                                  : Colors
                                  .red,

                              borderRadius:
                              BorderRadius
                                  .circular(
                                  14),
                            ),

                            child: Text(

                              passed
                                  ? 'PASSED'
                                  : 'FAILED',

                              style:
                              const TextStyle(
                                color: Colors
                                    .white,

                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// MARKS
                      Container(

                        width:
                        double.infinity,

                        padding:
                        const EdgeInsets
                            .all(18),

                        decoration:
                        BoxDecoration(
                          color:
                          Colors.blue
                              .shade50,

                          borderRadius:
                          BorderRadius
                              .circular(
                              18),
                        ),

                        child: Column(
                          children: [

                            const Text(
                              'Final Score',

                              style:
                              TextStyle(
                                color: Colors
                                    .black54,

                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(
                                height: 8),

                            Text(

                              '${submission.totalMarks} / ${assignment.totalMarks}',

                              style:
                              TextStyle(
                                color: Colors
                                    .blue
                                    .shade700,

                                fontSize: 34,

                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),

                            const SizedBox(
                                height: 8),

                            Text(

                              '${percentage.toStringAsFixed(0)}%',

                              style:
                              TextStyle(

                                color:
                                Colors.blue
                                    .shade900,

                                fontSize: 22,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// FEEDBACK
                      Text(
                        'Lecturer Feedback',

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

                      const SizedBox(height: 12),

                      Container(

                        width:
                        double.infinity,

                        padding:
                        const EdgeInsets
                            .all(16),

                        decoration:
                        BoxDecoration(

                          color:
                          isDarkMode
                              ? Colors.black54
                              : Colors
                              .blue.shade50,

                          borderRadius:
                          BorderRadius
                              .circular(
                              18),
                        ),

                        child: Text(

                          submission.feedback
                              .isEmpty

                              ? 'No feedback yet.'

                              : submission
                              .feedback,

                          style: TextStyle(
                            fontSize: 16,

                            height: 1.5,

                            color:
                            isDarkMode
                                ? Colors
                                .white70
                                : Colors
                                .black87,
                          ),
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
}