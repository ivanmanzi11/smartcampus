import 'package:flutter/material.dart';

import '../data/app_data.dart';

class AdminAssignmentsScreen
    extends StatefulWidget {

  final bool isDarkMode;

  const AdminAssignmentsScreen({

    super.key,

    required this.isDarkMode,
  });

  @override
  State<AdminAssignmentsScreen>
  createState() =>
      _AdminAssignmentsScreenState();
}

class _AdminAssignmentsScreenState
    extends State<AdminAssignmentsScreen> {

  void deleteAssignment(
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

            'Delete Assignment',

            style: TextStyle(

              color:
              widget.isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          content: Text(

            'Are you sure you want to delete this assignment?',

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

                  assignments.removeAt(
                      index);
                });

                Navigator.pop(
                    context);

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(

                  const SnackBar(

                    content: Text(
                      'Assignment deleted successfully',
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
        assignments.length,

        itemBuilder:
            (context, index) {

          final assignment =
          assignments[index];

          final assignmentSubs =

          submissions.where(

                (s) =>

            s.assignmentTitle ==
                assignment.title,
          ).toList();

          bool allGraded =

              assignmentSubs
                  .isNotEmpty &&

                  assignmentSubs.every(
                        (s) => s.graded,
                  );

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

                        Icons.assignment,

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

                            assignment.title,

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

                            assignment.course,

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

                /// DUE DATE
                Container(

                  width:
                  double.infinity,

                  padding:
                  const EdgeInsets
                      .all(12),

                  decoration:
                  BoxDecoration(

                    color:
                    isDarkMode
                        ? Colors.black54
                        : Colors.blue
                        .shade50,

                    borderRadius:
                    BorderRadius.circular(
                        14),
                  ),

                  child: Row(
                    children: [

                      Icon(

                        Icons.calendar_today,

                        color:
                        Colors.blue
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
                          isDarkMode
                              ? Colors
                              .white
                              : Colors
                              .black,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                    height: 12),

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
                    allGraded

                        ? Colors.green
                        .shade100

                        : isDarkMode
                        ? Colors.black54
                        : Colors.orange
                        .shade50,

                    borderRadius:
                    BorderRadius.circular(
                        14),
                  ),

                  child: Row(
                    children: [

                      Icon(

                        allGraded

                            ? Icons.check_circle

                            : Icons.people,

                        color:

                        allGraded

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

                          allGraded

                              ? 'All Submissions Graded'

                              : '${assignmentSubs.length} Submissions',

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

                      if (allGraded)

                        Container(

                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),

                          decoration:
                          BoxDecoration(

                            color:
                            Colors.green,

                            borderRadius:
                            BorderRadius
                                .circular(
                                10),
                          ),

                          child: const Text(

                            'GRADED',

                            style: TextStyle(

                              color:
                              Colors.white,

                              fontSize:
                              11,

                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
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