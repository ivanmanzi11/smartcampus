import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/assignment.dart';

class AdminSubmissionsScreen
    extends StatefulWidget {

  final bool isDarkMode;

  const AdminSubmissionsScreen({

    super.key,

    required this.isDarkMode,
  });

  @override
  State<AdminSubmissionsScreen>
  createState() =>
      _AdminSubmissionsScreenState();
}

class _AdminSubmissionsScreenState
    extends State<AdminSubmissionsScreen> {

  void deleteSubmission(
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

            'Delete Submission',

            style: TextStyle(

              color:
              widget.isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          content: Text(

            'Are you sure you want to delete this submission?',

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

                  submissions.removeAt(
                      index);
                });

                Navigator.pop(
                    context);

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(

                  const SnackBar(

                    content: Text(
                      'Submission deleted successfully',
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

    return Container(

      color:
      isDarkMode
          ? const Color(
          0xFF121212)
          : const Color(
          0xFFF4F7FC),

      child: ListView.builder(

        padding:
        const EdgeInsets.all(18),

        itemCount:
        submissions.length,

        itemBuilder:
            (context, index) {

          final submission =
          submissions[index];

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

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                /// TOP ROW
                Row(
                  children: [

                    CircleAvatar(

                      radius: 24,

                      backgroundColor:
                      Colors.indigo
                          .shade100,

                      child: Icon(

                        Icons.person,

                        color:
                        Colors.indigo
                            .shade700,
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

                            submission
                                .studentName,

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
                              height:
                              4),

                          Text(

                            submission
                                .assignmentTitle,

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

                    /// DELETE
                    IconButton(

                      onPressed: () {
                        deleteSubmission(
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

                const SizedBox(
                    height: 14),

                /// STATUS
                Container(

                  width:
                  double.infinity,

                  padding:
                  const EdgeInsets
                      .all(12),

                  decoration:
                  BoxDecoration(

                    color:
                    submission.graded

                        ? Colors.green
                        .shade100

                        : isDarkMode
                        ? Colors.black54
                        : Colors.orange
                        .shade100,

                    borderRadius:
                    BorderRadius.circular(
                        14),
                  ),

                  child: Row(
                    children: [

                      Icon(

                        submission.graded

                            ? Icons.check_circle

                            : Icons.pending,

                        color:

                        submission.graded

                            ? Colors.green
                            .shade700

                            : Colors.orange
                            .shade700,

                        size: 18,
                      ),

                      const SizedBox(
                          width: 8),

                      Expanded(
                        child: Text(

                          submission.graded

                              ? 'Submission Graded'

                              : 'Pending Grading',

                          style:
                          TextStyle(

                            fontWeight:
                            FontWeight.bold,

                            color:
                            isDarkMode
                                ? Colors
                                .white
                                : Colors
                                .black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                    height: 12),

                /// SCORE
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
                          height: 8),

                      Text(

                        '${submission.totalMarks} / ${assignment.totalMarks}',

                        style:
                        TextStyle(

                          fontSize: 28,

                          fontWeight:
                          FontWeight.bold,

                          color:
                          Colors.blue
                              .shade700,
                        ),
                      ),

                      const SizedBox(
                          height: 6),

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
              ],
            ),
          );
        },
      ),
    );
  }
}