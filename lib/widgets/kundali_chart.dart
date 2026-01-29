import 'package:flutter/material.dart';
import '../models/kundali_data.dart';
import 'kundali_painter.dart';

class KundaliChart extends StatelessWidget {
  final KundaliData kundaliData;
  final double? size;

  const KundaliChart({
    super.key,
    required this.kundaliData,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Colors based on theme
    final lineColor = isDark
        ? const Color(0xFFFF6633)
        : const Color(0xFFCC3300);
    final borderColor = isDark
        ? const Color(0xFFFF8844)
        : const Color(0xFFE67300);
    final textColor = isDark
        ? const Color(0xFFFF6633)
        : const Color(0xFFCC3300);
    final bgColor = isDark
        ? const Color(0xFF2D2518)
        : const Color(0xFFFFF8E7);

    return LayoutBuilder(
      builder: (context, constraints) {
        final chartSize = size ??
            (constraints.maxWidth < constraints.maxHeight
                ? constraints.maxWidth
                : constraints.maxHeight);

        return Center(
          child: Container(
            width: chartSize,
            height: chartSize,
            child: CustomPaint(
              size: Size(chartSize, chartSize),
              painter: KundaliPainter(
                kundaliData: kundaliData,
                lineColor: lineColor,
                borderColor: borderColor,
                textColor: textColor,
                backgroundColor: bgColor,
              ),
            ),
          ),
        );
      },
    );
  }
}
