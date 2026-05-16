import 'package:flutter/material.dart';

import '../data/app_data.dart';
import 'submission_detail_screen.dart';

class SubmissionsScreen extends StatefulWidget {

  final String assignmentTitle;

  final bool isDarkMode;

  const SubmissionsScreen({
    super.key,
    required this.assignmentTitle,
    required this.isDarkMode,
  });

  @override
  State<SubmissionsScreen> createState() =>
      _SubmissionsScreenState();
}

class _SubmissionsScreenState
    extends State<SubmissionsScreen> {

  late List filteredSubmissions;

  @override
  void initState() {

    super.initState();

    filteredSubmissions =
        submissions.where(

              (submission) =>

          submission.assignmentTitle ==
              widget.assignmentTitle,
    ).toList();
  }

  void deleteSubmission(
      int index) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          title:
          const Text(
              'Delete Submission'),

          content:
          const Text(
            'Are you sure you want to delete this submission?',
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(
                    context);
              },

              child:
              const Text(
                  'Cancel'),
            ),

            ElevatedButton(

              style:
              ElevatedButton
                  .styleFrom(

                backgroundColor:
                Colors.red,

                foregroundColor:
                Colors.white,
              ),

              onPressed: () {

                setState(() {

                  submissions.remove(
                      filteredSubmissions[
                      index]);

                  filteredSubmissions
                      .removeAt(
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

  Color getCardColor(
      int index) {

    List<Color> colors = [

      Colors.blue.shade50,
      Colors.indigo.shade50,
      Colors.lightBlue.shade50,
      Colors.cyan.shade50,
    ];

    return colors[
    index %
        colors.length];
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor:
      widget.isDarkMode
          ? const Color(
          0xFF121212)
          : const Color(
          0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        widget.isDarkMode
            ? Colors.black
            : Colors.blue,

        elevation: 0,

        title: const Text(

          'Student Submissions',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body:
      filteredSubmissions
          .isEmpty

          ? const Center(

        child: Text(

          'No submissions yet',

          style: TextStyle(
            fontSize: 18,
          ),
        ),
      )

          : ListView.builder(

        padding:
        const EdgeInsets.all(
            16),

        itemCount:
        filteredSubmissions
            .length,

        itemBuilder:
            (context, index) {

          final submission =
          filteredSubmissions[
          index];

          return Container(

            margin:
            const EdgeInsets.only(
                bottom: 18),

            decoration:
            BoxDecoration(

              color:
              widget.isDarkMode
                  ? Colors.grey
                  .shade900
                  : getCardColor(
                  index),

              borderRadius:
              BorderRadius.circular(
                  22),

              boxShadow: [

                BoxShadow(

                  color:
                  Colors.black12,

                  blurRadius: 6,

                  offset:
                  const Offset(
                      0,
                      3),
                ),
              ],
            ),

            child: Padding(

              padding:
              const EdgeInsets.all(
                  18),

              child: Column(

                children: [

                  /// TOP ROW
                  Row(

                    children: [

                      /// PROFILE
                      CircleAvatar(

                        radius: 28,

                        backgroundColor:
                        Colors.blue
                            .shade200,

                        child: Text(

                          submission
                              .studentName[
                          0]
                              .toUpperCase(),

                          style:
                          TextStyle(

                            color:
                            widget.isDarkMode
                                ? Colors
                                .black54
                                : Colors
                                .white,

                            fontWeight:
                            FontWeight
                                .bold,

                            fontSize:
                            22,
                          ),
                        ),
                      ),

                      const SizedBox(
                          width: 16),

                      /// STUDENT INFO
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
                                18,

                                fontWeight:
                                FontWeight
                                    .bold,

                                color:
                                widget.isDarkMode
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
                                  .regNumber,

                              style:
                              TextStyle(

                                color:
                                widget.isDarkMode
                                    ? Colors
                                    .white70
                                    : Colors
                                    .grey
                                    .shade700,
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// DELETE BUTTON
                      IconButton(

                        onPressed: () {

                          deleteSubmission(
                              index);
                        },

                        icon: Container(

                          padding:
                          const EdgeInsets
                              .all(
                              8),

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

                          child:
                          const Icon(

                            Icons.delete,

                            color:
                            Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                      height: 18),

                  /// ANSWER PREVIEW
                  Container(

                    width:
                    double.infinity,

                    padding:
                    const EdgeInsets
                        .all(14),

                    decoration:
                    BoxDecoration(

                      color:
                      widget.isDarkMode
                          ? Colors
                          .black54
                          : Colors
                          .white,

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

                              Icons
                                  .description,

                              color:
                              Colors
                                  .blue
                                  .shade700,
                            ),

                            const SizedBox(
                                width:
                                8),

                            const Text(

                              'Submission Preview',

                              style:
                              TextStyle(

                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height:
                            10),

                        Text(

                          submission
                              .answers
                              .map(
                                  (a) =>
                              a["answer"])
                              .join(
                              "\n\n"),

                          maxLines:
                          3,

                          overflow:
                          TextOverflow
                              .ellipsis,

                          style:
                          TextStyle(

                            height:
                            1.4,

                            color:
                            widget.isDarkMode
                                ? Colors
                                .white70
                                : Colors
                                .black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                      height: 18),

                  /// BUTTON
                  Row(

                    children: [

                      Expanded(

                        child:
                        ElevatedButton
                            .icon(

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
                              vertical:
                              14,
                            ),

                            shape:
                            RoundedRectangleBorder(

                              borderRadius:
                              BorderRadius
                                  .circular(
                                  14),
                            ),
                          ),

                          onPressed:
                              () {

                            Navigator
                                .push(

                              context,

                              MaterialPageRoute(

                                builder:
                                    (_) => SubmissionDetailScreen(

                                  submission:
                                  submission,

                                  isDarkMode:
                                  widget.isDarkMode,
                                ),
                              ),
                            );
                          },

                          icon:
                          const Icon(
                            Icons
                                .visibility,
                          ),

                          label:
                          const Text(
                            'View Details',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}