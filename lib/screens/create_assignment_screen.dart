import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../data/app_data.dart';
import '../services/storage_service.dart';

class CreateAssignmentScreen extends StatefulWidget {

  final bool isDarkMode;

  const CreateAssignmentScreen({
    super.key,
    required this.isDarkMode,
  });

  @override
  State<CreateAssignmentScreen> createState() =>
      _CreateAssignmentScreenState();
}

class _CreateAssignmentScreenState
    extends State<CreateAssignmentScreen> {

  final titleController = TextEditingController();
  final courseController = TextEditingController();
  final descriptionController =
  TextEditingController();

  final dueDateController =
  TextEditingController();

  List<Map<String, dynamic>> questions = [];

  void addQuestion(String type) {

    setState(() {

      questions.add({
        "type": type,
        "questionController":
        TextEditingController(),

        "marksController":
        TextEditingController(),

        "optionA": TextEditingController(),
        "optionB": TextEditingController(),
        "optionC": TextEditingController(),
        "optionD": TextEditingController(),
        "correctAnswer": "A",
      });
    });
  }

  Future<void> createAssignment() async {

    if (titleController.text.isEmpty ||
        courseController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        dueDateController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill all fields',
          ),
        ),
      );

      return;
    }

    assignments.add(
  Assignment(
    title: titleController.text.trim(),
    course: courseController.text.trim(),
    description: descriptionController.text.trim(),
    dueDate: dueDateController.text.trim(),

    /// lecturer instructions
    instructions:
        descriptionController.text.trim(),

    /// ADD QUESTIONS
    questions: questions.map((question) {

      return {

        "type": question["type"],

        "question":
            question["questionController"].text,

        "marks":
            question["marksController"].text,

        "optionA":
            question["optionA"].text,

        "optionB":
            question["optionB"].text,

        "optionC":
            question["optionC"].text,

        "optionD":
            question["optionD"].text,
        
        "correctAnswer":
            question["correctAnswer"],
      };

    }).toList(),
  ),
);

/// SAVE ASSIGNMENTS
await StorageService
    .saveAssignments(
        assignments);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Assignment created successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
    IconData? icon,
  }) {

    return TextField(

  controller: controller,
  maxLines: maxLines,

  style: TextStyle(
    color: widget.isDarkMode
        ? Colors.white
        : Colors.black,
  ),

      decoration: InputDecoration(

  /// THIS WAS MISSING
  labelText: label,

  labelStyle: TextStyle(
    color: widget.isDarkMode
        ? Colors.white70
        : Colors.black54,
  ),

  prefixIcon:
  icon != null ? Icon(
    icon,

    color: Colors.blue,
  ) : null,

  filled: true,

  fillColor: widget.isDarkMode
      ? Colors.black54
      : Colors.blue.shade50,

  border: OutlineInputBorder(
    borderRadius:
    BorderRadius.circular(16),

    borderSide: BorderSide.none,
  ),
),
    );
  }

  @override
  Widget build(BuildContext context) {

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
          'Create Assignment',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          /// TOP HEADER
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

              borderRadius:
              BorderRadius.circular(24),
            ),

            child: Row(
              children: [

                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,

                  child: Icon(
                    Icons.assignment,
                    color: Colors.blue,
                    size: 34,
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: const [

                      Text(
                        'New Assignment',

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        'Create questions and allocate marks',

                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// BASIC DETAILS
          buildTextField(
            controller: titleController,
            label: 'Assignment Title',
            icon: Icons.title,
          ),

          const SizedBox(height: 16),

          buildTextField(
            controller: courseController,
            label: 'Course',
            icon: Icons.book,
          ),

          const SizedBox(height: 16),

          buildTextField(
            controller: descriptionController,
            label: 'Description',
            icon: Icons.description,
            maxLines: 4,
          ),

          const SizedBox(height: 16),

          buildTextField(
            controller: dueDateController,
            label: 'Due Date',
            icon: Icons.calendar_month,
          ),

          const SizedBox(height: 30),

          /// QUESTIONS HEADER
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Text(
                'Questions',

                style: TextStyle(
                  color: widget.isDarkMode
    ? Colors.white
    : Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              PopupMenuButton<String>(

                icon: Container(
                  padding:
                  const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius:
                    BorderRadius.circular(
                        14),
                  ),

                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),

                onSelected: (value) {
                  addQuestion(value);
                },

                itemBuilder: (context) => [

                  const PopupMenuItem(
                    value: 'Open',
                    child: Text(
                      'Add Open Question',
                    ),
                  ),

                  const PopupMenuItem(
                    value: 'MCQ',
                    child: Text(
                      'Add Multiple Choice',
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// QUESTIONS LIST
          ...questions.asMap().entries.map(
                (entry) {

              int index = entry.key;

              var question = entry.value;

              return Container(
                margin:
                const EdgeInsets.only(
                    bottom: 20),

                padding:
                const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: widget.isDarkMode
    ? Colors.grey.shade900
    : Colors.white,

                  borderRadius:
                  BorderRadius.circular(
                      22),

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

                    /// HEADER
                    Row(
                      children: [

                        CircleAvatar(
                          backgroundColor:
                          Colors.blue
                              .shade100,

                          child: Text(
                            '${index + 1}',

                            style:
                            TextStyle(
                              color: Colors
                                  .blue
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
                            question["type"] ==
                                'MCQ'
                                ? 'Multiple Choice Question'
                                : 'Open Question',

                            style: TextStyle(
  fontSize: 18,

  fontWeight:
  FontWeight.bold,

  color: widget.isDarkMode
      ? Colors.white
      : Colors.black,
),
                          ),
                        ),

                        /// DELETE QUESTION
                        IconButton(
                          onPressed: () {

                            setState(() {
                              questions.removeAt(
                                  index);
                            });
                          },

                          icon: Container(
                            padding:
                            const EdgeInsets
                                .all(8),

                            decoration:
                            BoxDecoration(
                              color: Colors
                                  .red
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
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// QUESTION TEXT
                    buildTextField(
                      controller:
                      question[
                      "questionController"],

                      label:
                      'Enter Question',

                      icon: Icons.help,
                    ),

                    const SizedBox(height: 16),

                    /// MARKS
                    buildTextField(
                      controller:
                      question[
                      "marksController"],

                      label:
                      'Marks',

                      icon:
                      Icons.star,

                    ),

                    const SizedBox(height: 16),

                    /// MCQ OPTIONS
                    if (question["type"] ==
                        'MCQ') ...[

                      buildTextField(
                        controller:
                        question[
                        "optionA"],

                        label:
                        'Option A',
                      ),

                      const SizedBox(
                          height: 12),

                      buildTextField(
                        controller:
                        question[
                        "optionB"],

                        label:
                        'Option B',
                      ),

                      const SizedBox(
                          height: 12),

                      buildTextField(
                        controller:
                        question[
                        "optionC"],

                        label:
                        'Option C',
                      ),

                      const SizedBox(
                          height: 12),

                      buildTextField(
                        controller:
                        question[
                        "optionD"],

                        label:
                        'Option D',
                      ),

                      const SizedBox(height: 18),

Text(
  'Correct Answer',

  style: TextStyle(
    fontWeight:
    FontWeight.bold,

    color:
    widget.isDarkMode
        ? Colors.white
        : Colors.black,
  ),
),

const SizedBox(height: 10),

Container(

  padding:
  const EdgeInsets.symmetric(
    horizontal: 16,
  ),

  decoration: BoxDecoration(

    color:
    widget.isDarkMode
        ? Colors.black54
        : Colors.blue.shade50,

    borderRadius:
    BorderRadius.circular(16),
  ),

  child:
  DropdownButtonHideUnderline(

    child:
    DropdownButton<String>(

      value:
      question["correctAnswer"],

      dropdownColor:
      widget.isDarkMode
          ? Colors.grey.shade900
          : Colors.white,

      style: TextStyle(
        color:
        widget.isDarkMode
            ? Colors.white
            : Colors.black,
      ),

      isExpanded: true,

      items: const [

        DropdownMenuItem(
          value: "A",
          child:
          Text("Option A"),
        ),

        DropdownMenuItem(
          value: "B",
          child:
          Text("Option B"),
        ),

        DropdownMenuItem(
          value: "C",
          child:
          Text("Option C"),
        ),

        DropdownMenuItem(
          value: "D",
          child:
          Text("Option D"),
        ),
      ],

      onChanged: (value) {

        setState(() {

          question[
          "correctAnswer"] =
              value!;
        });
      },
    ),
  ),
),
                    ],
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          /// CREATE BUTTON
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

              onPressed: createAssignment,

              icon: const Icon(Icons.check),

              label: const Text(
                'Create Assignment',

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}