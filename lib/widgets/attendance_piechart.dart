import 'dart:math';

import 'package:flutter/material.dart';

class AttendancePieChart extends StatelessWidget {
  final int present;
  final int absent;
  final int leave;

  const AttendancePieChart({
    super.key,
    required this.present,
    required this.absent,
    required this.leave,
  });

  @override
  Widget build(BuildContext context) {
    final total = present + absent + leave;

    if (total == 0) return const SizedBox.shrink();
    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          builder: (context, value, _) {
            return CustomPaint(
              size: const Size(180, 180),
              painter: _AttendancePiePainter(
                present: present,
                absent: absent,
                leave: leave,
                animationValue: value,
              ),
            );
          },
        ),

        const SizedBox(height: 12),

        /// 🔹 Legends
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            _Legend(color: Colors.green, text: "Present"),
            SizedBox(width: 14),
            _Legend(color: Colors.red, text: "Absent"),
            SizedBox(width: 14),
            _Legend(color: Colors.orange, text: "Leave"),
          ],
        ),
      ],
    );
  }
}

class _AttendancePiePainter extends CustomPainter {
  final int present;
  final int absent;
  final int leave;
  final double animationValue;

  _AttendancePiePainter({
    required this.present,
    required this.absent,
    required this.leave,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final total = present + absent + leave;
    if (total == 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    double startAngle = -pi / 2;

    void draw(int value, Color color) {
      if (value == 0) return; // ✅ skip 0%

      final sweep = (value / total) * 2 * pi * animationValue;

      final paint = Paint()..color = color;
      canvas.drawArc(rect, startAngle, sweep, true, paint);

      /// 🔹 Percentage text inside sector
      final midAngle = startAngle + sweep / 2;
      final textOffset = Offset(
        center.dx + radius * 0.6 * cos(midAngle),
        center.dy + radius * 0.6 * sin(midAngle),
      );

      final percent = ((value / total) * 100).round();
      final tp = TextPainter(
        text: TextSpan(
          text: "$percent%",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(
        canvas,
        Offset(textOffset.dx - tp.width / 2, textOffset.dy - tp.height / 2),
      );

      startAngle += sweep;
    }

    draw(present, Colors.green);
    draw(absent, Colors.red);
    draw(leave, Colors.orange);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _Legend extends StatelessWidget {
  final Color color;
  final String text;

  const _Legend({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 10,
          width: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
