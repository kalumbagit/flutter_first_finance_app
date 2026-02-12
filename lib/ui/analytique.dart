import 'dart:math';
import 'package:flutter/material.dart';

class AnalytiquePage extends StatelessWidget {
  const AnalytiquePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // valeurs
    final invest = 0.3;
    final depense = 0.25;
    final appro = 0.2;
    final moyenne = 0.1;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          /// 🔵 COLONNE GAUCHE (Donut Chart)
          Column(
            children: [
              const Text(
                "Analyses",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 110,
                height: 110,
                child: CustomPaint(
                  painter: _DonutPainter(
                    values: [invest, depense, appro, moyenne],
                    colors: [
                      Colors.purple,
                      Colors.redAccent,
                      Colors.blue,
                      Colors.green,
                    ],
                  ),

                  child: const Center(
                    child: Text(
                      "\$430K",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 18),

          /// 🟣 COLONNE DROITE (Tout sur une ligne)
          Expanded(
            child: Column(
              children: const [
                _StatLine(
                  title: "Invest.",
                  percent: 0.6,
                  amount: "\$230K",
                  color: Colors.purple,
                ),
                SizedBox(height: 12),
                _StatLine(
                  title: "Dépense",
                  percent: 0.25,
                  amount: "\$120K",
                  color: Colors.redAccent,
                ),
                SizedBox(height: 12),
                _StatLine(
                  title: "Appro.",
                  percent: 0.10,
                  amount: "\$80K",
                  color: Colors.blue,
                ),
                SizedBox(height: 12),
                _StatLine(
                  title: "Moy.",
                  percent: 0.03,
                  amount: "\$15K",
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;

  _DonutPainter({required this.values, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final startAngle = -pi / 2;
    double currentAngle = startAngle;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.butt;

    for (int i = 0; i < values.length; i++) {
      final sweepAngle = 2 * pi * values[i];
      paint.color = colors[i];
      canvas.drawArc(rect, currentAngle, sweepAngle, false, paint);
      currentAngle += sweepAngle;
    }

    // partie vide
    if (values.reduce((a, b) => a + b) < 1) {
      paint.color = Colors.grey.shade200;
      final remaining = 1 - values.reduce((a, b) => a + b);
      canvas.drawArc(rect, currentAngle, 2 * pi * remaining, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _StatLine extends StatelessWidget {
  final String title;
  final double percent;
  final String amount;
  final Color color;

  const _StatLine({
    required this.title,
    required this.percent,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 65,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
        Expanded(
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 4,
            backgroundColor: color.withValues(alpha: 0.15),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
        const SizedBox(width: 6),
        Text(amount, style: const TextStyle(fontSize: 10)),
        const SizedBox(width: 4),
        Text(
          "${(percent * 100).toInt()}%",
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }
}
