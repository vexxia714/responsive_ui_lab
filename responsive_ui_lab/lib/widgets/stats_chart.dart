import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/dashboard_data.dart';

class StatsChart extends StatelessWidget {
  const StatsChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        titlesData: const FlTitlesData(show: false),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            spots: DashboardData.salesData
                .asMap()
                .entries
                .map((e) => FlSpot(e.key.toDouble(),
                    (e.value['amount'] as num?)?.toDouble() ?? 0.0))
                .toList(),
          )
        ],
      ),
    );
  }
}
