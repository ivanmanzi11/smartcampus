import 'package:flutter/material.dart';

import 'package:fl_chart/fl_chart.dart';

import '../models/user.dart';
import '../models/assignment.dart';

import '../data/app_data.dart';

class StudentAnalyticsScreen
    extends StatelessWidget {

  final AppUser user;

  final bool isDarkMode;

  const StudentAnalyticsScreen({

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

    /// GRAPH POINTS
    List<FlSpot> graphPoints = [];

    /// STATISTICS
    double average = 0;

    double highest = 0;

    double lowest = 100;

    if (studentSubmissions
        .isNotEmpty) {

      double total = 0;

      for (
      int i = 0;

      i < studentSubmissions.length;

      i++
      ) {

        final submission =
        studentSubmissions[i];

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

        /// GRAPH
        graphPoints.add(

          FlSpot(
            i.toDouble(),
            percentage,
          ),
        );

        /// TOTAL
        total += percentage;

        /// HIGHEST
        if (percentage >
            highest) {

          highest =
              percentage;
        }

        /// LOWEST
        if (percentage <
            lowest) {

          lowest =
              percentage;
        }
      }

      average =
          total /
              studentSubmissions.length;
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
          'Analytics',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(

        padding:
        const EdgeInsets.all(20),

        children: [

          /// HEADER CARD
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
                  radius: 42,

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
              ],
            ),
          ),

          const SizedBox(height: 28),

          /// STATISTICS
          Row(
            children: [

              Expanded(
                child: buildStatCard(
                  title: 'Average',
                  value:
                  '${average.toStringAsFixed(1)}%',

                  icon:
                  Icons.analytics,

                  color:
                  Colors.blue,

                  isDarkMode:
                  isDarkMode,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: buildStatCard(
                  title: 'Highest',
                  value:
                  '${highest.toStringAsFixed(0)}%',

                  icon:
                  Icons.trending_up,

                  color:
                  Colors.green,

                  isDarkMode:
                  isDarkMode,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [

              Expanded(
                child: buildStatCard(
                  title: 'Lowest',
                  value:
                  '${lowest.toStringAsFixed(0)}%',

                  icon:
                  Icons.trending_down,

                  color:
                  Colors.red,

                  isDarkMode:
                  isDarkMode,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: buildStatCard(
                  title: 'Assignments',
                  value:
                  studentSubmissions
                      .length
                      .toString(),

                  icon:
                  Icons.assignment,

                  color:
                  Colors.orange,

                  isDarkMode:
                  isDarkMode,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// GRAPH TITLE
          Text(
            'Performance Graph',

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

          /// GRAPH CARD
          Container(

            height: 320,

            padding:
            const EdgeInsets.all(20),

            decoration: BoxDecoration(

              color:
              isDarkMode
                  ? Colors.grey.shade900
                  : Colors.white,

              borderRadius:
              BorderRadius.circular(28),

              boxShadow: [
                BoxShadow(
                  color:
                  Colors.black12,

                  blurRadius: 6,
                ),
              ],
            ),

            child: LineChart(

              LineChartData(

                minY: 0,
                maxY: 100,

                gridData:
                FlGridData(
                  show: true,
                ),

                titlesData:
                FlTitlesData(

                  leftTitles:
                  AxisTitles(

                    sideTitles:
                    SideTitles(

                      showTitles:
                      true,

                      reservedSize:
                      40,
                    ),
                  ),

                  bottomTitles:
                  AxisTitles(

                    sideTitles:
                    SideTitles(

                      showTitles:
                      true,

                      getTitlesWidget:
                          (value, meta) {

                        int index =
                        value.toInt();

                        if (index >=
                            studentSubmissions
                                .length) {

                          return
                          const Text('');
                        }

                        return Padding(

                          padding:
                          const EdgeInsets
                              .only(top: 8),

                          child: Text(
                            'A${index + 1}',

                            style:
                            TextStyle(
                              fontSize:
                              12,

                              color:
                              isDarkMode
                                  ? Colors
                                  .white70
                                  : Colors
                                  .black54,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                borderData:
                FlBorderData(
                  show: false,
                ),

                lineBarsData: [

                  LineChartBarData(

                    spots:
                    graphPoints,

                    isCurved:
                    true,

                    color:
                    Colors.blue,

                    barWidth:
                    5,

                    dotData:
                    FlDotData(
                      show: true,
                    ),

                    belowBarData:
                    BarAreaData(
                      show: true,

                      color:
                      Colors.blue
                          .withOpacity(
                          0.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildStatCard({

    required String title,

    required String value,

    required IconData icon,

    required Color color,

    required bool isDarkMode,
  }) {

    return Container(

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color:
        isDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        borderRadius:
        BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black12,

            blurRadius: 6,
          ),
        ],
      ),

      child: Column(
        children: [

          CircleAvatar(

            backgroundColor:
            color.withOpacity(0.15),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            value,

            style: TextStyle(
              fontSize: 28,

              fontWeight:
              FontWeight.bold,

              color:
              isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,

            style: TextStyle(
              color:
              isDarkMode
                  ? Colors.white70
                  : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}