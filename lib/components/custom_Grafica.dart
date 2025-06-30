import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CustomGrafica extends StatelessWidget {
  final int tiempo;
  final int distancia;
  final int calorias;

  const CustomGrafica({
    super.key,
    required this.tiempo,
    required this.distancia,
    required this.calorias,
  });

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: _getMaxY(),
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(),
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: _getBottomTitle,
              reservedSize: 32,
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: _getBarGroups(),
      ),
    );
  }

  List<BarChartGroupData> _getBarGroups() {
    return [
      _barGroup(0, calorias.toDouble(), const Color.fromARGB(255, 185, 86, 31)),
      _barGroup(
          1, distancia.toDouble(), const Color.fromARGB(255, 243, 165, 64)),
      _barGroup(2, tiempo.toDouble(), const Color.fromARGB(255, 71, 106, 57)),
    ];
  }

  BarChartGroupData _barGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 30,
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
      ],
    );
  }

  Widget _getBottomTitle(double value, TitleMeta meta) {
    final style = TextStyle(
      color: Colors.black87,
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );
    String label;
    switch (value.toInt()) {
      case 0:
        label = 'Calorías';
        break;
      case 1:
        label = 'Distancia';
        break;
      case 2:
        label = 'Tiempo';
        break;
      default:
        label = '';
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(label, style: style),
    );
  }

  double _getMaxY() {
    final values = [tiempo, distancia, calorias];
    final max = values.reduce((a, b) => a > b ? a : b);
    return max.toDouble() + 10; // margen extra
  }
}
