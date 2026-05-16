import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../models/assignment.dart';

import '../data/app_data.dart';

class LecturerAnalyticsScreen
    extends StatelessWidget {

  final bool isDarkMode;

  const LecturerAnalyticsScreen({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {

    /// ONLY GRADED
    final gradedSubmissions =

    submissions.where(
          (s) => s.graded,
    ).toList();

    /// AVERAGE %
    double averagePercentage = 0;

    /// HIGHEST %
    double highestPercentage = 0;

    /// LOWEST %
    double lowestPercentage = 100;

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

        if (percentage <
            lowestPercentage) {

          lowestPercentage =
              percentage;
        }
      }

      averagePercentage =
          total /
              gradedSubmissions
                  .length;
    }

    /// ASSIGNMENT AVERAGES %
    Map<String, double>
    assignmentAverages = {};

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
        const EdgeInsets.all(18),

        children: [

          /// CARDS
          Row(
            children: [

              Expanded(
                child: buildCard(

                  title:
                  'Average',

                  value:
                  '${averagePercentage.toStringAsFixed(1)}%',

                  icon:
                  Icons.analytics,

                  color:
                  Colors.blue,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: buildCard(

                  title:
                  'Highest',

                  value:
                  '${highestPercentage.toStringAsFixed(0)}%',

                  icon:
                  Icons.star,

                  color:
                  Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              Expanded(
                child: buildCard(

                  title:
                  'Lowest',

                  value:
                  '${lowestPercentage.toStringAsFixed(0)}%',

                  icon:
                  Icons.trending_down,

                  color:
                  Colors.orange,
                ),
              ),

              const SizedBox(width: 12),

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

          const SizedBox(height: 24),

          /// TITLE
          Text(
            'Assignment Performance',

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

          /// GRAPH
          Container(

            height: 340,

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

              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                ),
              ],
            ),

            child: BarChart(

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
                      Colors.grey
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
                            Colors.blue.shade400,
                            Colors.blue.shade700,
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