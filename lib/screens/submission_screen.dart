import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../models/user.dart';
import '../models/submission.dart';
import '../data/app_data.dart';
import '../services/storage_service.dart';

class SubmissionScreen extends StatefulWidget {

  final Assignment assignment;
  final AppUser user;

  /// DARK MODE
  final bool isDarkMode;

  const SubmissionScreen({
    super.key,
    required this.assignment,
    required this.user,
    required this.isDarkMode,
  });

  @override
  State<SubmissionScreen> createState() =>
      _SubmissionScreenState();
}

class _SubmissionScreenState
    extends State<SubmissionScreen> {

  Map<int, TextEditingController>
  openControllers = {};

  Map<int, String> mcqAnswers = {};

  @override
  void initState() {
    super.initState();

    for (int i = 0;
    i < widget.assignment.questions.length;
    i++) {

      var question =
      widget.assignment.questions[i];

      if (question["type"] == "Open") {

        openControllers[i] =
            TextEditingController();
      }
    }
  }

  Future<void> submitWork() async {

    String finalAnswer = "";

    for (int i = 0;
    i < widget.assignment.questions.length;
    i++) {

      var question =
      widget.assignment.questions[i];

      finalAnswer +=
      "\nQuestion ${i + 1}: ${question["question"]}\n";

      if (question["type"] == "Open") {

        finalAnswer +=
        "Answer: ${openControllers[i]?.text ?? ""}\n";
      }

      else {

        finalAnswer +=
        "Selected Answer: ${mcqAnswers[i] ?? ""}\n";
      }

      finalAnswer +=
      "-----------------------------------\n";
    }

    submissions.add(
      Submission(
        studentName:
        widget.user.fullName,

        regNumber:
        widget.user.regNumber,

        assignmentTitle:
        widget.assignment.title,

        answer: finalAnswer,

        dateSubmitted:
        DateTime.now()
            .toString()
            .substring(0, 10),
      ),
    );

    /// SAVE SUBMISSIONS
await StorageService
    .saveSubmissions(
        submissions);

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Assignment submitted successfully',
        ),
      ),
    );

    Navigator.pop(context);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    bool isDarkMode =
        widget.isDarkMode;

    return Scaffold(

      backgroundColor: isDarkMode
          ? const Color(0xFF121212)
          : const Color(0xFFF4F7FC),

      appBar: AppBar(

        backgroundColor:
        isDarkMode
            ? Colors.black
            : Colors.blue,

        elevation: 0,

        title: const Text(
          'Assignment Submission',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          /// HEADER
          Container(
            padding: const EdgeInsets.all(20),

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

            child: Row(
              children: [

                const CircleAvatar(
                  radius: 34,

                  backgroundImage:
                  NetworkImage(
                    'https://i.pravatar.cc/300',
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

                        style:
                        const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        widget.assignment.title,

                        style:
                        const TextStyle(
                          color:
                          Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// QUESTIONS
          ...widget.assignment.questions
              .asMap()
              .entries
              .map((entry) {

            int index = entry.key;

            var question =
            entry.value;

            return Container(
              margin:
              const EdgeInsets.only(
                  bottom: 22),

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
                    offset:
                    const Offset(0, 3),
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
                        Colors.blue
                            .shade100,

                        child: Text(
                          '${index + 1}',

                          style: TextStyle(
                            color:
                            Colors.blue
                                .shade700,

                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          question["question"],

                          style:
                          TextStyle(
                            fontSize: 18,

                            fontWeight:
                            FontWeight
                                .bold,

                            color: isDarkMode
                                ? Colors
                                .white
                                : Colors
                                .black,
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
                      color:
                      Colors.orange
                          .shade100,

                      borderRadius:
                      BorderRadius.circular(
                          14),
                    ),

                    child: Text(
                      '${question["marks"]} Marks',

                      style: TextStyle(
                        color:
                        Colors.orange
                            .shade900,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// OPEN QUESTION
                  if (question["type"] ==
                      "Open") ...[

                    TextField(
                      controller:
                      openControllers[
                      index],

                      maxLines: 6,

                      style: TextStyle(
                        color: isDarkMode
                            ? Colors.white
                            : Colors.black,
                      ),

                      decoration:
                      InputDecoration(
                        hintText:
                        'Write your answer here...',

                        hintStyle:
                        TextStyle(
                          color: isDarkMode
                              ? Colors
                              .white70
                              : Colors
                              .black54,
                        ),

                        filled: true,

                        fillColor:
                        isDarkMode
                            ? Colors
                            .black54
                            : Colors.blue
                            .shade50,

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius
                              .circular(
                              18),

                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                    ),
                  ],

                  /// MCQ QUESTION
                  if (question["type"] ==
                      "MCQ") ...[

                    buildMCQOption(
                      index,
                      question["optionA"],
                      isDarkMode,
                    ),

                    buildMCQOption(
                      index,
                      question["optionB"],
                      isDarkMode,
                    ),

                    buildMCQOption(
                      index,
                      question["optionC"],
                      isDarkMode,
                    ),

                    buildMCQOption(
                      index,
                      question["optionD"],
                      isDarkMode,
                    ),
                  ],
                ],
              ),
            );
          }),

          const SizedBox(height: 10),

          /// SUBMIT BUTTON
          SizedBox(
            width: double.infinity,

            child: ElevatedButton.icon(

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.blue,

                foregroundColor:
                Colors.white,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 18,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      18),
                ),
              ),

              onPressed: submitWork,

              icon:
              const Icon(Icons.send),

              label: const Text(
                'Submit Assignment',

                style: TextStyle(
                  fontSize: 16,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget buildMCQOption(
      int index,
      String option,
      bool isDarkMode,
      ) {

    return Container(
      margin:
      const EdgeInsets.only(
          bottom: 14),

      decoration: BoxDecoration(

        color: isDarkMode
            ? Colors.black54
            : Colors.blue.shade50,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: RadioListTile<String>(

        value: option,

        groupValue:
        mcqAnswers[index],

        activeColor: Colors.blue,

        title: Text(
          option,

          style: TextStyle(
            color: isDarkMode
                ? Colors.white
                : Colors.black,
          ),
        ),

        onChanged: (value) {

          setState(() {
            mcqAnswers[index] =
            value!;
          });
        },
      ),
    );
  }
}