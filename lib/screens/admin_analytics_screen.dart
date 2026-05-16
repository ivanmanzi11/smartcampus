import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../data/app_data.dart';

class AdminAnalyticsScreen
    extends StatelessWidget {

  final bool isDarkMode;

  const AdminAnalyticsScreen({

    super.key,

    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {

    /// GRADED ONLY
    final gradedSubmissions =

    submissions.where(
          (s) => s.graded,
    ).toList();

    /// OVERALL AVERAGE
    double overallAverage = 0;

    /// HIGHEST
    double highestAverage = 0;

    /// LOWEST
    double lowestAverage = 100;

    /// STUDENT PERFORMANCE
    Map<String, double>
    studentAverages = {};

    /// ASSIGNMENT AVERAGES
    Map<String, double>
    assignmentAverages = {};

    /// STUDENT CALCULATIONS
    final studentNames =

    submissions
        .map((s) =>
    s.studentName)
        .toSet();

    for (var student
    in studentNames) {

      final studentSubs =

      submissions.where(
            (s) =>

        s.studentName ==
            student &&

            s.graded,
      ).toList();

      if (studentSubs
          .isNotEmpty) {

        double total = 0;

        for (var s
        in studentSubs) {

          final assignment =
          assignments.firstWhere(

                (a) =>

            a.title ==
                s.assignmentTitle,
          );

          double percentage =

              (
                  s.totalMarks /
                      assignment.totalMarks
              ) * 100;

          total += percentage;
        }

        double avg =
            total /
                studentSubs.length;

        studentAverages[
        student] = avg;

        overallAverage += avg;

        if (avg >
            highestAverage) {

          highestAverage =
              avg;
        }

        if (avg <
            lowestAverage) {

          lowestAverage =
              avg;
        }
      }
    }

    if (studentAverages
        .isNotEmpty) {

      overallAverage =

          overallAverage /
              studentAverages.length;
    }

    /// ASSIGNMENT CALCULATIONS
    final assignmentNames =

    submissions
        .map((s) =>
    s.assignmentTitle)
        .toSet();

    for (var assignmentName
    in assignmentNames) {

      final assignmentSubs =

      submissions.where(
            (s) =>

        s.assignmentTitle ==
            assignmentName &&

            s.graded,
      ).toList();

      if (assignmentSubs
          .isNotEmpty) {

        double total = 0;

        for (var s
        in assignmentSubs) {

          final assignment =
          assignments.firstWhere(

                (a) =>

            a.title ==
                s.assignmentTitle,
          );

          double percentage =

              (
                  s.totalMarks /
                      assignment.totalMarks
              ) * 100;

          total += percentage;
        }

        assignmentAverages[
        assignmentName] =

            total /
                assignmentSubs.length;
      }
    }

    return Container(

      color:
      isDarkMode
          ? const Color(
          0xFF121212)
          : const Color(
          0xFFF4F7FC),

      child: ListView(

        padding:
        const EdgeInsets.all(18),

        children: [

          /// TOP CARDS
          Row(
            children: [

              Expanded(
                child: buildCard(

                  title:
                  'Average',

                  value:
                  '${overallAverage.toStringAsFixed(1)}%',

                  icon:
                  Icons.analytics,

                  color:
                  Colors.blue,
                ),
              ),

              const SizedBox(
                  width: 12),

              Expanded(
                child: buildCard(

                  title:
                  'Highest',

                  value:
                  '${highestAverage.toStringAsFixed(0)}%',

                  icon:
                  Icons.star,

                  color:
                  Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              Expanded(
                child: buildCard(

                  title:
                  'Lowest',

                  value:
                  '${lowestAverage.toStringAsFixed(0)}%',

                  icon:
                  Icons.trending_down,

                  color:
                  Colors.orange,
                ),
              ),

              const SizedBox(
                  width: 12),

              Expanded(
                child: buildCard(

                  title:
                  'Graded',

                  value:
                  gradedSubmissions
                      .length
                      .toString(),

                  icon:
                  Icons.check_circle,

                  color:
                  Colors.indigo,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// GRAPH TITLE
          Text(

            'Assignments Performance',

            style: TextStyle(

              fontSize: 22,

              fontWeight:
              FontWeight.bold,

              color:
              isDarkMode
                  ? Colors.white
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 18),

          /// GRAPH
          Container(

            height: 340,

            padding:
            const EdgeInsets.all(
                14),

            decoration:
            BoxDecoration(

              color:
              isDarkMode
                  ? Colors.grey
                  .shade900
                  : Colors.white,

              borderRadius:
              BorderRadius.circular(
                  22),

              boxShadow: const [

                BoxShadow(
                  color:
                  Colors.black12,

                  blurRadius: 6,
                ),
              ],
            ),

            child: assignmentAverages
                .isEmpty

                ? Center(

              child: Text(

                'No graded submissions yet',

                style: TextStyle(

                  color:
                  isDarkMode
                      ? Colors.white70
                      : Colors.black54,

                  fontSize: 16,
                ),
              ),
            )

                : BarChart(

              BarChartData(

                alignment:
                BarChartAlignment
                    .spaceAround,

                maxY: 100,

                minY: 0,

                borderData:
                FlBorderData(
                  show: false,
                ),

                gridData:
                FlGridData(

                  show: true,

                  drawVerticalLine:
                  false,

                  horizontalInterval:
                  20,

                  getDrawingHorizontalLine:
                      (value) {

                    return FlLine(

                      color:
                      isDarkMode
                          ? Colors.grey
                          .shade800
                          : Colors.grey
                          .shade300,

                      strokeWidth:
                      1,
                    );
                  },
                ),

                titlesData:
                FlTitlesData(

                  rightTitles:
                  const AxisTitles(
                    sideTitles:
                    SideTitles(
                      showTitles:
                      false,
                    ),
                  ),

                  topTitles:
                  const AxisTitles(
                    sideTitles:
                    SideTitles(
                      showTitles:
                      false,
                    ),
                  ),

                  leftTitles:
                  AxisTitles(

                    sideTitles:
                    SideTitles(

                      showTitles:
                      true,

                      reservedSize:
                      34,

                      interval: 20,

                      getTitlesWidget:
                          (value, meta) {

                        return Text(

                          '${value.toInt()}%',

                          style: TextStyle(

                            fontSize:
                            11,

                            fontWeight:
                            FontWeight.w600,

                            color:
                            isDarkMode
                                ? Colors.white70
                                : Colors.black54,
                          ),
                        );
                      },
                    ),
                  ),

                  bottomTitles:
                  AxisTitles(

                    sideTitles:
                    SideTitles(

                      showTitles:
                      true,

                      reservedSize:
                      42,

                      getTitlesWidget:
                          (value, meta) {

                        final keys =
                        assignmentAverages
                            .keys
                            .toList();

                        if (value
                            .toInt() >=
                            keys.length) {

                          return const SizedBox();
                        }

                        return Padding(

                          padding:
                          const EdgeInsets.only(
                              top: 8),

                          child: SizedBox(

                            width: 80,

                            child: Text(

                              keys[value
                                  .toInt()],

                              textAlign:
                              TextAlign.center,

                              overflow:
                              TextOverflow
                                  .ellipsis,

                              maxLines: 2,

                              style: TextStyle(

                                fontSize: 12,

                                fontWeight:
                                FontWeight.bold,

                                color:
                                isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                barGroups:
                assignmentAverages
                    .entries
                    .toList()
                    .asMap()
                    .entries
                    .map((entry) {

                  int index =
                      entry.key;

                  double value =
                      entry.value
                          .value;

                  return BarChartGroupData(

                    x: index,

                    barsSpace: 4,

                    barRods: [

                      BarChartRodData(

                        toY: value,

                        width: 26,

                        borderRadius:
                        BorderRadius.circular(
                            8),

                        gradient:
                        LinearGradient(

                          colors: [
                            Colors.indigo.shade400,
                            Colors.indigo.shade700,
                          ],

                          begin:
                          Alignment.bottomCenter,

                          end:
                          Alignment.topCenter,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard({

    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        vertical: 12,
      ),

      decoration: BoxDecoration(

        color: color,

        borderRadius:
        BorderRadius.circular(
            16),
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