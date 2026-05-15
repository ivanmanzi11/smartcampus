import 'package:flutter/material.dart';
import '../models/submission.dart';
import '../services/storage_service.dart';
import '../data/app_data.dart';

class SubmissionDetailScreen extends StatefulWidget {

  final Submission submission;

  /// ADD THIS
  final bool isDarkMode;

  const SubmissionDetailScreen({
    super.key,
    required this.submission,

    /// ADD THIS
    required this.isDarkMode,
  });

  @override
  State<SubmissionDetailScreen> createState() =>
      _SubmissionDetailScreenState();
}

class _SubmissionDetailScreenState
    extends State<SubmissionDetailScreen> {
  final TextEditingController feedbackController =
      TextEditingController();

  final TextEditingController q1Controller =
      TextEditingController();

  final TextEditingController q2Controller =
      TextEditingController();

  final TextEditingController q3Controller =
      TextEditingController();

  int totalMarks = 0;

  @override
void initState() {

  super.initState();

  /// LOAD EXISTING FEEDBACK
  feedbackController.text =
      widget.submission.feedback;

  /// LOAD EXISTING MARKS
  if (widget.submission
      .questionMarks.length >= 3) {

    q1Controller.text =
        widget.submission
            .questionMarks[0]
            .toString();

    q2Controller.text =
        widget.submission
            .questionMarks[1]
            .toString();

    q3Controller.text =
        widget.submission
            .questionMarks[2]
            .toString();
  }

  totalMarks =
      widget.submission.totalMarks;
}

  void calculateMarks() {
    int q1 = int.tryParse(q1Controller.text) ?? 0;
    int q2 = int.tryParse(q2Controller.text) ?? 0;
    int q3 = int.tryParse(q3Controller.text) ?? 0;

    setState(() {
      totalMarks = q1 + q2 + q3;
    });
  }

  Widget buildMarkField(
      String label,
      TextEditingController controller,
      ) {
    return Expanded(
      child: TextField(
        style: TextStyle(
  color: widget.isDarkMode
      ? Colors.white
      : Colors.black,
),
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(

  labelText: label,

  labelStyle: TextStyle(
    color: widget.isDarkMode
        ? Colors.white70
        : Colors.black54,
  ),

  filled: true,

  fillColor: widget.isDarkMode
      ? Colors.black54
      : Colors.blue.shade50,

  border: OutlineInputBorder(

    borderRadius:
    BorderRadius.circular(14),

    borderSide: BorderSide(
      color: widget.isDarkMode
          ? Colors.white24
          : Colors.black12,
    ),
  ),
),
        onChanged: (value) {
          calculateMarks();
        },
      ),
    );
  }

  Widget infoTile(
      IconData icon,
      String title,
      String value,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: widget.isDarkMode
    ? Colors.black54
    : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: Icon(icon, color: Colors.blue),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
  fontWeight: FontWeight.bold,

  color: widget.isDarkMode
      ? Colors.white70
      : Colors.black54,
),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: TextStyle(
  fontSize: 16,

  color: widget.isDarkMode
      ? Colors.white
      : Colors.black,
),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final submission = widget.submission;

    return Scaffold(
      backgroundColor: widget.isDarkMode
    ? const Color(0xFF121212)
    : const Color(0xFFF4F7FC),

      appBar: AppBar(
        backgroundColor:
    widget.isDarkMode
        ? Colors.black
        : Colors.blue,
        elevation: 0,
        title: const Text(
          'Submission Details',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          /// TOP HEADER CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: widget.isDarkMode
    ? [
        Colors.grey.shade900,
        Colors.grey.shade800,
      ]
    : [
        Colors.blue.shade700,
        Colors.blue.shade400,
      ],
              ),
              borderRadius: BorderRadius.circular(24),
            ),

            child: Row(
              children: [

                /// STUDENT INFO
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        submission.studentName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
  submission.regNumber,

  style: const TextStyle(
    color: Colors.white70,
    fontSize: 16,
  ),
),

const SizedBox(height: 10),

Container(

  padding:
  const EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 8,
  ),

  decoration: BoxDecoration(

    color:
    submission.graded
        ? Colors.green
        : Colors.orange,

    borderRadius:
    BorderRadius.circular(14),
  ),

  child: Text(

    submission.graded
        ? 'GRADED'
        : 'PENDING',

    style: const TextStyle(
      color: Colors.white,
      fontWeight:
      FontWeight.bold,
    ),
  ),
),
                    ],
                  ),
                ),

                /// PROFILE PHOTO
                const CircleAvatar(
                  radius: 38,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/300',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// ASSIGNMENT DETAILS
          infoTile(
            Icons.assignment,
            'Assignment',
            submission.assignmentTitle,
          ),

          infoTile(
            Icons.calendar_month,
            'Date Submitted',
            submission.dateSubmitted,
          ),

          const SizedBox(height: 10),

          /// ANSWER SECTION
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: widget.isDarkMode
    ? Colors.grey.shade900
    : Colors.white,
              borderRadius:
              BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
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
                      Icons.description,
                      color: Colors.blue.shade700,
                    ),

                    const SizedBox(width: 10),

                    Text(
  'Student Answer',
                      style: TextStyle(
                        color: widget.isDarkMode
    ? Colors.white
    : Colors.black,
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Text(
                  submission.answer,
                  style: TextStyle(
  fontSize: 16,
  height: 1.5,

  color: widget.isDarkMode
      ? Colors.white70
      : Colors.black87,
),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// MARKING SECTION
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: widget.isDarkMode
    ? Colors.grey.shade900
    : Colors.white,
              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
  'Marks Allocation',
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,

    color: widget.isDarkMode
        ? Colors.white
        : Colors.black,
  ),
),

                const SizedBox(height: 20),

                Row(
                  children: [
                    buildMarkField(
                        'Q1',
                        q1Controller),
                    const SizedBox(width: 10),
                    buildMarkField(
                        'Q2',
                        q2Controller),
                    const SizedBox(width: 10),
                    buildMarkField(
                        'Q3',
                        q3Controller),
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade700,
                    borderRadius:
                    BorderRadius.circular(
                        16),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'Total Marks',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '${widget.submission.totalMarks} / 100',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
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

          const SizedBox(height: 24),

          /// LECTURER RESPONSE
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: widget.isDarkMode
    ? Colors.grey.shade900
    : Colors.white,
              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
  'Lecturer Feedback',
                  style: TextStyle(
                    color: widget.isDarkMode
    ? Colors.white
    : Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
  style: TextStyle(
    color: widget.isDarkMode
        ? Colors.white
        : Colors.black,
  ),

  controller: feedbackController,
  maxLines: 5,

  decoration: InputDecoration(

    hintText:
    'Write your feedback here...',

    hintStyle: TextStyle(
      color: widget.isDarkMode
          ? Colors.white70
          : Colors.black54,
    ),

    filled: true,

    fillColor: widget.isDarkMode
        ? Colors.black54
        : Colors.blue.shade50,

    border: OutlineInputBorder(
      borderRadius:
      BorderRadius.circular(16),

      borderSide: BorderSide(
        color: widget.isDarkMode
            ? Colors.white24
            : Colors.black12,
      ),
    ),
  ),
),

                const SizedBox(height: 20),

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
                        vertical: 16,
                      ),
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius
                            .circular(16),
                      ),
                    ),
                    onPressed: () async {

  int q1 =
      int.tryParse(
          q1Controller.text) ??
          0;

  int q2 =
      int.tryParse(
          q2Controller.text) ??
          0;

  int q3 =
      int.tryParse(
          q3Controller.text) ??
          0;

  int total =
      q1 + q2 + q3;

  /// SAVE INTO SUBMISSION
  widget.submission.questionMarks = [
    q1,
    q2,
    q3,
  ];

  widget.submission.totalMarks =
      total;

  widget.submission.feedback =
      feedbackController.text;

  widget.submission.graded = true;

  /// SAVE UPDATED SUBMISSIONS
await StorageService
    .saveSubmissions(
        submissions);

  setState(() {
    totalMarks = total;
  });

  ScaffoldMessenger.of(context)
      .showSnackBar(

    const SnackBar(
      content: Text(
        'Submission graded successfully',
      ),
    ),
  );
},
                    icon: const Icon(Icons.send),
                    label:
                    const Text('Submit Feedback'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}