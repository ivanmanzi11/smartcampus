import 'package:flutter/material.dart';

import '../models/assignment.dart';

import '../data/app_data.dart';

class LecturerGradesScreen
    extends StatelessWidget {

  final bool isDarkMode;

  const LecturerGradesScreen({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {

    /// TOTAL GRADED
    final gradedSubmissions =

    submissions.where(
          (s) => s.graded,
    ).toList();

    /// PENDING
    final pendingSubmissions =

    submissions.where(
          (s) => !s.graded,
    ).toList();

    /// HIGHEST %
    double highestPercentage = 0;

    /// AVERAGE %
    double averagePercentage = 0;

    if (gradedSubmissions
        .isNotEmpty) {

      double total = 0;

      for (var submission
      in gradedSubmissions) {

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

        if (percentage >
            highestPercentage) {

          highestPercentage =
              percentage;
        }
      }

      averagePercentage =
          total /
              gradedSubmissions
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
          'Grades',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(18),

        children: [

          /// SUMMARY CARDS
          Row(
            children: [

              Expanded(
                child: buildStatCard(

                  title:
                  'Graded',

                  value:
                  gradedSubmissions
                      .length
                      .toString(),

                  color:
                  Colors.green,

                  icon:
                  Icons.check_circle,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: buildStatCard(

                  title:
                  'Pending',

                  value:
                  pendingSubmissions
                      .length
                      .toString(),

                  color:
                  Colors.orange,

                  icon:
                  Icons.pending,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              Expanded(
                child: buildStatCard(

                  title:
                  'Average',

                  value:
                  '${averagePercentage.toStringAsFixed(1)}%',

                  color:
                  Colors.blue,

                  icon:
                  Icons.analytics,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: buildStatCard(

                  title:
                  'Highest',

                  value:
                  '${highestPercentage.toStringAsFixed(0)}%',

                  color:
                  Colors.indigo,

                  icon:
                  Icons.star,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          /// TITLE
          Text(
            'Student Grades',

            style: TextStyle(
              fontSize: 20,
              fontWeight:
              FontWeight.bold,

              color:
              isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 16),

          /// SUBMISSION LIST
          ...submissions.map((submission) {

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

            return Container(

              margin:
              const EdgeInsets.only(
                  bottom: 16),

              padding:
              const EdgeInsets.all(14),

              decoration: BoxDecoration(

                color:
                isDarkMode
                    ? Colors.grey.shade900
                    : Colors.white,

                borderRadius:
                BorderRadius.circular(
                    20),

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
                CrossAxisAlignment.start,

                children: [

                  /// TOP ROW
                  Row(
                    children: [

                      CircleAvatar(

                        radius: 22,

                        backgroundColor:
                        Colors.blue.shade100,

                        child: Icon(
                          Icons.person,

                          size: 20,

                          color:
                          Colors.blue
                              .shade700,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                          children: [

                            Text(
                              submission
                                  .studentName,

                              style:
                              TextStyle(
                                fontWeight:
                                FontWeight.bold,

                                fontSize: 16,

                                color:
                                isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),

                            const SizedBox(
                                height: 4),

                            Text(
                              submission
                                  .assignmentTitle,

                              style:
                              TextStyle(

                                fontSize: 13,

                                color:
                                isDarkMode
                                    ? Colors.white70
                                    : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// STATUS
                      Container(

                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),

                        decoration:
                        BoxDecoration(

                          color:
                          submission.graded
                              ? Colors.green
                              .shade100
                              : Colors.orange
                              .shade100,

                          borderRadius:
                          BorderRadius.circular(
                              12),
                        ),

                        child: Text(

                          submission.graded
                              ? 'GRADED'
                              : 'PENDING',

                          style: TextStyle(

                            fontSize: 12,

                            color:
                            submission.graded
                                ? Colors.green
                                .shade700
                                : Colors.orange
                                .shade700,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// SCORE BOX
                  Container(

                    width: double.infinity,

                    padding:
                    const EdgeInsets.all(14),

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

                    child: Column(
                      children: [

                        Text(
                          'Final Score',

                          style: TextStyle(

                            fontSize: 13,

                            color:
                            isDarkMode
                                ? Colors.white70
                                : Colors.black54,
                          ),
                        ),

                        const SizedBox(
                            height: 6),

                        Text(

                          '${submission.totalMarks} / ${assignment.totalMarks}',

                          style:
                          TextStyle(
                            fontSize: 24,

                            fontWeight:
                            FontWeight.bold,

                            color:
                            Colors.blue
                                .shade700,
                          ),
                        ),

                        const SizedBox(
                            height: 8),

                        Text(

                          '${percentage.toStringAsFixed(0)}%',

                          style:
                          TextStyle(
                            fontSize: 20,

                            fontWeight:
                            FontWeight.bold,

                            color:
                            Colors.blue
                                .shade900,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// FEEDBACK
                  Text(

                    'Feedback',

                    style: TextStyle(

                      fontSize: 16,

                      fontWeight:
                      FontWeight.bold,

                      color:
                      isDarkMode
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(

                    width: double.infinity,

                    padding:
                    const EdgeInsets.all(14),

                    decoration: BoxDecoration(

                      color:
                      isDarkMode
                          ? Colors.black54
                          : Colors.grey
                          .shade100,

                      borderRadius:
                      BorderRadius.circular(
                          16),
                    ),

                    child: Text(

                      submission.feedback
                          .isEmpty

                          ? 'No feedback yet.'

                          : submission.feedback,

                      style: TextStyle(

                        fontSize: 13,

                        color:
                        isDarkMode
                            ? Colors.white70
                            : Colors.black87,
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

  Widget buildStatCard({

    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        vertical: 12,
      ),

      decoration: BoxDecoration(

        color: color,

        borderRadius:
        BorderRadius.circular(16),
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