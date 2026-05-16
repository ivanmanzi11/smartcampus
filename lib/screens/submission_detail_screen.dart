import 'package:flutter/material.dart';

import '../models/submission.dart';
import '../models/assignment.dart';

import '../data/app_data.dart';
import '../services/storage_service.dart';

class SubmissionDetailScreen
    extends StatefulWidget {

  final Submission submission;

  final bool isDarkMode;

  const SubmissionDetailScreen({

    super.key,

    required this.submission,

    required this.isDarkMode,
  });

  @override
  State<SubmissionDetailScreen>
  createState() =>
      _SubmissionDetailScreenState();
}

class _SubmissionDetailScreenState
    extends State<SubmissionDetailScreen> {

  final TextEditingController
  feedbackController =
  TextEditingController();

  Map<int, TextEditingController>
  markControllers = {};

  int totalMarks = 0;

  late Assignment assignment;

  @override
  void initState() {

    super.initState();

    feedbackController.text =
        widget.submission.feedback;

    assignment =
        assignments.firstWhere(
              (a) =>

          a.title ==
              widget.submission
                  .assignmentTitle,
    );

    /// CREATE CONTROLLERS
    for (
    int i = 0;

    i < assignment
        .questions.length;

    i++
    ) {

      markControllers[i] =
          TextEditingController();

      if (
      widget.submission
          .questionMarks
          .length >
          i
      ) {

        markControllers[i]!
            .text =

            widget.submission
                .questionMarks[i]
                .toString();
      }
    }

    totalMarks =
        widget.submission
            .totalMarks;

    autoGradeMCQs();
  }

  void autoGradeMCQs() {

    List<int> marks = [];

    int total = 0;

    for (
    int i = 0;

    i < assignment
        .questions.length;

    i++
    ) {

      var question =
      assignment.questions[i];

      var answer =
      widget.submission
          .answers[i]["answer"];

      /// MCQ AUTO GRADING
      if (
      question["type"] ==
          "MCQ"
      ) {

        int score = 0;

        if (
        answer ==
            question[
            "correctAnswer"]
        ) {

          score =
          question["marks"];
        }

        marks.add(score);

        total += score;

        markControllers[i]
            ?.text =
            score.toString();
      }

      /// OPEN QUESTION
      else {

        int existing = 0;

        if (
        widget.submission
            .questionMarks
            .length >
            i
        ) {

          existing =
          widget.submission
              .questionMarks[i];
        }

        marks.add(existing);

        total += existing;
      }
    }

    widget.submission
        .questionMarks = marks;

    totalMarks = total;
  }

  void calculateTotal() {

    int total = 0;

    for (
    int i = 0;

    i < assignment
        .questions.length;

    i++
    ) {

      total +=
          int.tryParse(
            markControllers[i]
                ?.text ??
                "0",
          ) ??
              0;
    }

    setState(() {
      totalMarks = total;
    });
  }

  @override
  Widget build(BuildContext context) {

    bool isDarkMode =
        widget.isDarkMode;

    return Scaffold(

      backgroundColor:
      isDarkMode
          ? const Color(
          0xFF121212)
          : const Color(
          0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        isDarkMode
            ? Colors.black
            : Colors.blue,

        title: const Text(
          'Submission Details',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(18),

        children: [

          /// HEADER
          Container(

            padding:
            const EdgeInsets.all(14),

            decoration: BoxDecoration(

              gradient:
              LinearGradient(
                colors:
                isDarkMode
                    ? [
                  Colors.grey
                      .shade900,
                  Colors.grey
                      .shade800,
                ]
                    : [
                  Colors.blue
                      .shade700,
                  Colors.blue
                      .shade400,
                ],
              ),

              borderRadius:
              BorderRadius.circular(
                  22),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(

                  widget.submission
                      .studentName,

                  style:
                  const TextStyle(
                    color:
                    Colors.white,

                    fontSize: 20,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 6),

                Text(

                  widget.submission
                      .regNumber,

                  style:
                  const TextStyle(
                    color:
                    Colors.white70,
                  ),
                ),

                const SizedBox(
                    height: 10),

                Container(

                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal:
                    12,
                    vertical:
                    6,
                  ),

                  decoration:
                  BoxDecoration(

                    color:
                    Colors.white24,

                    borderRadius:
                    BorderRadius.circular(
                        12),
                  ),

                  child: Text(

                    assignment.title,

                    style:
                    const TextStyle(
                      color:
                      Colors.white,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          /// QUESTIONS
          ...assignment.questions
              .asMap()
              .entries
              .map((entry) {

            int index =
                entry.key;

            var question =
                entry.value;

            var answer =
            widget.submission
                .answers[index]
            ["answer"];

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
                    : Colors
                    .white,

                borderRadius:
                BorderRadius.circular(
                    20),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(

                    'Question ${index + 1}',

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
                      height: 10),

                  Text(

                    question[
                    "question"],

                    style:
                    TextStyle(

                      fontSize:
                      15,

                      color:
                      isDarkMode
                          ? Colors
                          .white70
                          : Colors
                          .black87,
                    ),
                  ),

                  const SizedBox(
                      height: 14),

                  Container(

                    padding:
                    const EdgeInsets
                        .symmetric(
                      horizontal:
                      12,
                      vertical: 6,
                    ),

                    decoration:
                    BoxDecoration(

                      color:
                      Colors.orange
                          .shade100,

                      borderRadius:
                      BorderRadius.circular(
                          12),
                    ),

                    child: Text(

                      '${question["marks"]} Marks',

                      style:
                      TextStyle(
                        color:
                        Colors.orange
                            .shade900,

                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 16),

                  /// ANSWER
                  Text(

                    'Student Answer',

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

                  const SizedBox(
                      height: 8),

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
                          ? Colors
                          .black54
                          : Colors
                          .blue
                          .shade50,

                      borderRadius:
                      BorderRadius.circular(
                          16),
                    ),

                    child: Text(

                      answer,

                      style:
                      TextStyle(

                        color:
                        isDarkMode
                            ? Colors
                            .white70
                            : Colors
                            .black87,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 16),

                  /// MCQ
                  if (
                  question["type"] ==
                      "MCQ"
                  ) ...[

                    Container(

                      width:
                      double.infinity,

                      padding:
                      const EdgeInsets
                          .all(14),

                      decoration:
                      BoxDecoration(

                        color:
                        Colors.green
                            .shade100,

                        borderRadius:
                        BorderRadius.circular(
                            16),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          Text(

                            'Correct Answer: ${question["correctAnswer"]}',

                            style:
                            TextStyle(

                              color:
                              Colors.green
                                  .shade900,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                              height:
                              10),

                          Text(

                            'Auto Score: ${markControllers[index]?.text ?? "0"} / ${question["marks"]}',

                            style:
                            TextStyle(

                              color:
                              Colors.green
                                  .shade900,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  /// OPEN QUESTION
                  if (
                  question["type"] ==
                      "Open"
                  ) ...[

                    Text(

                      'Lecturer Marks',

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

                    const SizedBox(
                        height: 10),

                    TextField(

                      controller:
                      markControllers[
                      index],

                      keyboardType:
                      TextInputType
                          .number,

                      style:
                      TextStyle(

                        color:
                        isDarkMode
                            ? Colors
                            .white
                            : Colors
                            .black,
                      ),

                      decoration:
                      InputDecoration(

                        hintText:
                        'Enter marks',

                        filled:
                        true,

                        fillColor:
                        isDarkMode
                            ? Colors
                            .black54
                            : Colors
                            .blue
                            .shade50,

                        border:
                        OutlineInputBorder(

                          borderRadius:
                          BorderRadius.circular(
                              16),

                          borderSide:
                          BorderSide.none,
                        ),
                      ),

                      onChanged:
                          (value) {

                        calculateTotal();
                      },
                    ),
                  ],
                ],
              ),
            );
          }),

          /// TOTAL
          Container(

            padding:
            const EdgeInsets.all(18),

            decoration:
            BoxDecoration(

              color:
              Colors.blue,

              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Column(
              children: [

                const Text(

                  'Final Score',

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 8),

                Text(

                  '$totalMarks / ${assignment.totalMarks}',

                  style: const TextStyle(

                    color: Colors.white,

                    fontSize: 32,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(

                  '${((totalMarks / assignment.totalMarks) * 100).toStringAsFixed(0)}%',

                  style: const TextStyle(

                    color: Colors.white70,

                    fontSize: 20,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// FEEDBACK
          Container(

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
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(

                  'Lecturer Feedback',

                  style:
                  TextStyle(

                    fontSize:
                    18,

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

                const SizedBox(
                    height: 14),

                TextField(

                  controller:
                  feedbackController,

                  maxLines: 5,

                  style:
                  TextStyle(

                    color:
                    isDarkMode
                        ? Colors
                        .white
                        : Colors
                        .black,
                  ),

                  decoration:
                  InputDecoration(

                    hintText:
                    'Write feedback here...',

                    filled:
                    true,

                    fillColor:
                    isDarkMode
                        ? Colors
                        .black54
                        : Colors
                        .blue
                        .shade50,

                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(
                          16),

                      borderSide:
                      BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 20),

                SizedBox(

                  width:
                  double.infinity,

                  child:
                  ElevatedButton.icon(

                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.blue,

                      foregroundColor:
                      Colors.white,

                      padding:
                      const EdgeInsets.symmetric(
                        vertical:
                        16,
                      ),

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                            16),
                      ),
                    ),

                    onPressed:
widget.submission.graded

    ? null

    : () async {

                      List<int>
                      marks =
                      [];

                      for (
                      int i = 0;

                      i <
                          assignment
                              .questions
                              .length;

                      i++
                      ) {

                        marks.add(

                          int.tryParse(
                            markControllers[i]
                                ?.text ??
                                "0",
                          ) ??
                              0,
                        );
                      }

                      widget.submission
                          .questionMarks =
                          marks;

                      widget.submission
                          .totalMarks =
                          totalMarks;

                      widget.submission
                          .feedback =
                          feedbackController
                              .text;

                      widget.submission
                          .graded =
                      true;

                      await StorageService
                          .saveSubmissions(
                          submissions);

                      ScaffoldMessenger.of(
                          context)
                          .showSnackBar(

                        const SnackBar(

                          content: Text(
                            'Submission graded successfully',
                          ),
                        ),
                      );

                      setState(() {});
                    },

                    icon:
                    const Icon(
                        Icons.check),

                    label: Text(

  widget.submission.graded
      ? 'Graded'
      : 'Submit Grading',
),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}