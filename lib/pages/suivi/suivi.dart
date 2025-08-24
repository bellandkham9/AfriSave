import 'package:flutter/material.dart';
import 'dart:math';

class Suivi extends StatefulWidget {
  const Suivi({super.key});

  @override
  State<Suivi> createState() => _SuiviState();
}

class _SuiviState extends State<Suivi> {
  final List<List<double>> _lines = [
    [15, 17, 10, 13, 18],
    [10, 12, 11, 9, 13],
    [10, 14, 11, 10, 2],
  ];

  final List<Color> _lineColors = [Colors.purple, Colors.orange, Colors.teal];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        title: const Text("Suivi"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const Divider(),
              _buildCustomLineChart(),
              SizedBox(height: 30.0,),
              _buildStatsCards(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomLineChart() {
    return SizedBox(
      width: MediaQuery.of(context).size.width*0.9,
      height: 250,
      child: CustomPaint(
        painter: LineChartPainter(_lines, _lineColors),
        child: Container(),
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatCard("TOTAL DEPOT", "22.100 FCFA", Colors.green.shade900, Colors.white),
            _buildStatCard("TOTAL RETRAIT", "0.0 FCFA", Colors.red.shade900, Colors.white),
          ],
        ),
        const SizedBox(height: 50.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStatCardLarge("Espace personelle ", "150.00", Colors.grey.shade200, Colors.black87),

          ],
        ),
        const SizedBox(height: 8.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatCard("Cagnotte", "1250.00", Colors.grey.shade200, Colors.black87),
            _buildStatCard("Tontine", "0.00", Colors.grey.shade200, Colors.black87),
          ],
        ),
        const SizedBox(height: 10.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStatCardLarge("Espace personelle ", "150.00", Colors.red.shade800, Colors.white),

          ],
        ),
        const SizedBox(height: 10.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStatCardLarge("Espace personelle ", "150.00", Colors.green.shade900, Colors.white),

          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: bgColor,
      ),
      width: MediaQuery.of(context).size.width*0.45,
      height: MediaQuery.of(context).size.height / 10,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, textAlign: TextAlign.center),
          const SizedBox(height: 15.0),
          Text(value, style: TextStyle(fontSize: 22, color: textColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStatCardLarge(String title, String value, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: bgColor,
      ),
      width: MediaQuery.of(context).size.width*0.90,
      height: MediaQuery.of(context).size.height / 10,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, textAlign: TextAlign.center),
          const SizedBox(height: 15.0),
          Text(value, style: TextStyle(fontSize: 22, color: textColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }


}

class LineChartPainter extends CustomPainter {
  final List<List<double>> lines;
  final List<Color> colors;

  LineChartPainter(this.lines, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1;

    final double xStep = size.width / 4;
    final double yStep = size.height / 20;

    for (int i = 0; i <= 4; i++) {
      canvas.drawLine(Offset(xStep * i, 0), Offset(xStep * i, size.height), gridPaint);
    }
    for (int i = 0; i <= 4; i++) {
      canvas.drawLine(Offset(0, size.height - i * yStep * 5), Offset(size.width, size.height - i * yStep * 5), gridPaint);
    }

    for (int l = 0; l < lines.length; l++) {
      final Paint linePaint = Paint()
        ..color = colors[l]
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke;

      final Path path = Path();
      for (int i = 0; i < lines[l].length; i++) {
        final dx = i * xStep;
        final dy = size.height - lines[l][i] * yStep;
        if (i == 0) {
          path.moveTo(dx, dy);
        } else {
          path.lineTo(dx, dy);
        }
      }
      canvas.drawPath(path, linePaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
