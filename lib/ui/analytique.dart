import 'dart:math';
import 'package:flutter/material.dart';

class AnalytiquePage extends StatelessWidget {
  const AnalytiquePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Valeurs optimisées pour la cohérence visuelle
    const totalBalance = "\$430,000";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// 🔵 SECTION GRAPHIQUE (Gauche)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Vue d'ensemble",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[400],
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CustomPaint(
                      painter: _DonutPainter(
                        values: [0.4, 0.25, 0.2, 0.1], // Proportions
                        colors: [
                          const Color(0xFF6366F1), // Indigo (Cartes)
                          const Color(0xFFF43F5E), // Rose (Appro)
                          const Color(0xFF0EA5E9), // Sky (Invest)
                          const Color(0xFF10B981), // Emerald (Moyenne)
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        totalBalance,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Text(
                        "Total",
                        style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(width: 32),

          /// 🟣 SECTION STATISTIQUES (Droite)
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _StatLine(
                  title: "Nbre de Card",
                  amount: "124",
                  percent: 0.75,
                  color: Color(0xFF6366F1),
                ),
                SizedBox(height: 16),
                _StatLine(
                  title: "Approvision.",
                  amount: "\$80K",
                  percent: 0.45,
                  color: Color(0xFFF43F5E),
                ),
                SizedBox(height: 16),
                _StatLine(
                  title: "Utilisation Moy.",
                  amount: "64%",
                  percent: 0.64,
                  color: Color(0xFF10B981),
                ),
                SizedBox(height: 16),
                _StatLine(
                  title: "Investissement",
                  amount: "\$230K",
                  percent: 0.90,
                  color: Color(0xFF0EA5E9),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatLine extends StatelessWidget {
  final String title;
  final String amount;
  final double percent;
  final Color color;

  const _StatLine({
    required this.title,
    required this.amount,
    required this.percent,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.grey[500],
              ),
            ),
            Text(
              amount,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 6,
            backgroundColor: color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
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
    double startAngle = -pi / 2;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round; // Soft edges

    for (int i = 0; i < values.length; i++) {
      final sweepAngle = 2 * pi * values[i];
      // On réduit un peu le sweepAngle pour créer un petit espacement "Premium"
      paint.color = colors[i];
      canvas.drawArc(
        rect.deflate(paint.strokeWidth / 2),
        startAngle + 0.05,
        sweepAngle - 0.1,
        false,
        paint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
