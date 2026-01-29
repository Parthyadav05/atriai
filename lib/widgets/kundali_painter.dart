import 'package:flutter/material.dart';
import '../models/kundali_data.dart';

/// A CustomPainter that renders a traditional North Indian Kundali (Vedic astrology birth chart).
///
/// The North Indian chart layout consists of:
/// - Outer decorative border with curved petal corners
/// - Two concentric rectangular frames (thick outer, thin inner)
/// - A square with diagonal X lines from corner to corner
/// - An inner diamond connecting the midpoints of each side
/// - 12 house regions containing zodiac signs and planets
///
/// House arrangement (traditional North Indian - FIXED positions):
/// ```
///              [XII]    [I]     [II]
///                 \     /\      /
///                  \   /  \    /
///           [XI]    \ /    \  /    [III]
///                    X      X
///           [X]     / \    / \     [IV]
///                  /   \  /   \
///                 /     \/     \
///              [IX]    [VII]   [V]
///                 \     /\     /
///                  \   /  \   /
///              [VIII]       [VI]
/// ```
/// Where House I (Lagna/Ascendant) is ALWAYS at the top center diamond position.
class KundaliPainter extends CustomPainter {
  final KundaliData kundaliData;
  final Color lineColor;
  final Color borderColor;
  final Color textColor;
  final Color backgroundColor;

  KundaliPainter({
    required this.kundaliData,
    this.lineColor = const Color(0xFFCC3300),
    this.borderColor = const Color(0xFFE67300),
    this.textColor = const Color(0xFFCC3300),
    this.backgroundColor = const Color(0xFFFFF8E7),
  });

  // Roman numerals for house numbers
  static const List<String> _romanNumerals = [
    '', 'I', 'II', 'III', 'IV', 'V', 'VI',
    'VII', 'VIII', 'IX', 'X', 'XI', 'XII'
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width;
    final double borderMargin = s * 0.02; // Margin for decorative border
    final double chartMargin = s * 0.08; // Margin for main chart square

    // Define key points for the chart structure
    final topLeft = Offset(chartMargin, chartMargin);
    final topRight = Offset(s - chartMargin, chartMargin);
    final bottomLeft = Offset(chartMargin, s - chartMargin);
    final bottomRight = Offset(s - chartMargin, s - chartMargin);
    final center = Offset(s / 2, s / 2);

    // Midpoints of each side (for the inner diamond)
    final topMid = Offset(s / 2, chartMargin);
    final rightMid = Offset(s - chartMargin, s / 2);
    final bottomMid = Offset(s / 2, s - chartMargin);
    final leftMid = Offset(chartMargin, s / 2);

    // Paint objects
    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    final outerBorderPaint = Paint()
      ..color = borderColor
      ..strokeWidth = s * 0.015
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final innerBorderPaint = Paint()
      ..color = borderColor
      ..strokeWidth = s * 0.006
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = s * 0.004
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // === STEP 1: Draw background with outer decorative petal border ===
    final outerPath = _createPetalBorderPath(s, borderMargin, s * 0.05);
    canvas.drawPath(outerPath, bgPaint);
    canvas.drawPath(outerPath, outerBorderPaint);

    // === STEP 2: Draw inner decorative petal border ===
    final innerPetalPath = _createPetalBorderPath(s, borderMargin + s * 0.025, s * 0.035);
    canvas.drawPath(innerPetalPath, innerBorderPaint);

    // === STEP 3: Draw the main chart square ===
    final squarePath = Path()
      ..moveTo(topLeft.dx, topLeft.dy)
      ..lineTo(topRight.dx, topRight.dy)
      ..lineTo(bottomRight.dx, bottomRight.dy)
      ..lineTo(bottomLeft.dx, bottomLeft.dy)
      ..close();
    canvas.drawPath(squarePath, linePaint);

    // === STEP 4: Draw diagonal lines (corner to corner) - creates the X ===
    canvas.drawLine(topLeft, bottomRight, linePaint);
    canvas.drawLine(topRight, bottomLeft, linePaint);

    // === STEP 5: Draw inner diamond (connecting midpoints) ===
    final diamondPath = Path()
      ..moveTo(topMid.dx, topMid.dy)
      ..lineTo(rightMid.dx, rightMid.dy)
      ..lineTo(bottomMid.dx, bottomMid.dy)
      ..lineTo(leftMid.dx, leftMid.dy)
      ..close();
    canvas.drawPath(diamondPath, linePaint);

    // === STEP 6: Draw small house numbers near center ===
    _drawCenterHouseNumbers(canvas, s, center, chartMargin);

    // === STEP 7: Draw house contents in correct positions ===
    _drawAllHouseContents(
      canvas, s, chartMargin,
      topLeft, topRight, bottomLeft, bottomRight,
      topMid, rightMid, bottomMid, leftMid, center,
    );
  }

  /// Creates a decorative border path with smooth rounded corners.
  Path _createPetalBorderPath(double s, double margin, double cornerRadius) {
    final path = Path();
    final m = margin;
    final r = cornerRadius;

    // Create a rounded rectangle path
    path.moveTo(m + r, m);

    // Top edge
    path.lineTo(s - m - r, m);

    // Top-right corner (smooth arc)
    path.quadraticBezierTo(s - m, m, s - m, m + r);

    // Right edge
    path.lineTo(s - m, s - m - r);

    // Bottom-right corner (smooth arc)
    path.quadraticBezierTo(s - m, s - m, s - m - r, s - m);

    // Bottom edge
    path.lineTo(m + r, s - m);

    // Bottom-left corner (smooth arc)
    path.quadraticBezierTo(m, s - m, m, s - m - r);

    // Left edge
    path.lineTo(m, m + r);

    // Top-left corner (smooth arc)
    path.quadraticBezierTo(m, m, m + r, m);

    path.close();
    return path;
  }

  /// Draws small house numbers (1-12) near the center of the chart.
  void _drawCenterHouseNumbers(Canvas canvas, double s, Offset center, double margin) {
    final fontSize = s * 0.025;
    final textStyle = TextStyle(
      color: textColor.withOpacity(0.4),
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
    );

    // Define positions for each number relative to center
    final numberPositions = <int, Offset>{
      1: Offset(center.dx, center.dy - s * 0.12),
      2: Offset(center.dx - s * 0.08, center.dy - s * 0.08),
      3: Offset(center.dx - s * 0.12, center.dy - s * 0.04),
      4: Offset(center.dx - s * 0.12, center.dy + s * 0.04),
      5: Offset(center.dx - s * 0.08, center.dy + s * 0.08),
      6: Offset(center.dx - s * 0.04, center.dy + s * 0.12),
      7: Offset(center.dx, center.dy + s * 0.12),
      8: Offset(center.dx + s * 0.04, center.dy + s * 0.12),
      9: Offset(center.dx + s * 0.08, center.dy + s * 0.08),
      10: Offset(center.dx + s * 0.12, center.dy + s * 0.04),
      11: Offset(center.dx + s * 0.12, center.dy - s * 0.04),
      12: Offset(center.dx + s * 0.08, center.dy - s * 0.08),
    };

    for (final entry in numberPositions.entries) {
      final painter = TextPainter(
        text: TextSpan(text: '${entry.key}', style: textStyle),
        textDirection: TextDirection.ltr,
      );
      painter.layout();
      painter.paint(
        canvas,
        Offset(entry.value.dx - painter.width / 2, entry.value.dy - painter.height / 2),
      );
    }
  }

  /// Draws all 12 house contents in their correct North Indian positions.
  void _drawAllHouseContents(
    Canvas canvas,
    double s,
    double margin,
    Offset topLeft,
    Offset topRight,
    Offset bottomLeft,
    Offset bottomRight,
    Offset topMid,
    Offset rightMid,
    Offset bottomMid,
    Offset leftMid,
    Offset center,
  ) {
    final sideLen = s - 2 * margin;

    // House I - Top center triangle (Lagna/Ascendant)
    final house1Center = Offset(s / 2, margin + sideLen * 0.18);

    // House II - Upper LEFT corner triangle
    final house2Center = Offset(margin + sideLen * 0.18, margin + sideLen * 0.18);

    // House III - LEFT side, upper trapezoid
    final house3Center = Offset(margin + sideLen * 0.12, margin + sideLen * 0.38);

    // House IV - LEFT middle (left of center diamond)
    final house4Center = Offset(margin + sideLen * 0.18, s / 2);

    // House V - LEFT side, lower trapezoid
    final house5Center = Offset(margin + sideLen * 0.12, s - margin - sideLen * 0.38);

    // House VI - Bottom LEFT corner triangle
    final house6Center = Offset(margin + sideLen * 0.18, s - margin - sideLen * 0.18);

    // House VII - Bottom center triangle (opposite to Lagna)
    final house7Center = Offset(s / 2, s - margin - sideLen * 0.18);

    // House VIII - Bottom RIGHT corner triangle
    final house8Center = Offset(s - margin - sideLen * 0.18, s - margin - sideLen * 0.18);

    // House IX - RIGHT side, lower trapezoid
    final house9Center = Offset(s - margin - sideLen * 0.12, s - margin - sideLen * 0.38);

    // House X - RIGHT middle (right of center diamond)
    final house10Center = Offset(s - margin - sideLen * 0.18, s / 2);

    // House XI - RIGHT side, upper trapezoid
    final house11Center = Offset(s - margin - sideLen * 0.12, margin + sideLen * 0.38);

    // House XII - Upper RIGHT corner triangle
    final house12Center = Offset(s - margin - sideLen * 0.18, margin + sideLen * 0.18);

    // Draw each house with its content
    _drawHouseContent(canvas, s, 1, house1Center, isLagna: true);
    _drawHouseContent(canvas, s, 2, house2Center, isCorner: true);
    _drawHouseContent(canvas, s, 3, house3Center, isSide: true);
    _drawHouseContent(canvas, s, 4, house4Center);
    _drawHouseContent(canvas, s, 5, house5Center, isSide: true);
    _drawHouseContent(canvas, s, 6, house6Center, isCorner: true);
    _drawHouseContent(canvas, s, 7, house7Center);
    _drawHouseContent(canvas, s, 8, house8Center, isCorner: true);
    _drawHouseContent(canvas, s, 9, house9Center, isSide: true);
    _drawHouseContent(canvas, s, 10, house10Center);
    _drawHouseContent(canvas, s, 11, house11Center, isSide: true);
    _drawHouseContent(canvas, s, 12, house12Center, isCorner: true);
  }

  /// Draws the content for a single house: Roman numeral, zodiac sign, and planets.
  void _drawHouseContent(
    Canvas canvas,
    double size,
    int house,
    Offset center, {
    bool isLagna = false,
    bool isCorner = false,
    bool isSide = false,
  }) {
    final sign = kundaliData.houseToSign[house] ?? house;
    final planets = kundaliData.getPlanetsInHouse(house);
    final signAbbr = KundaliData.getSignAbbr(sign);

    // Adjust font sizes based on house type (corners have less space)
    final double baseFontSize;
    if (isCorner) {
      baseFontSize = size * 0.030;
    } else if (isSide) {
      baseFontSize = size * 0.032;
    } else {
      baseFontSize = size * 0.038;
    }

    // === Roman Numeral ===
    final housePainter = TextPainter(
      text: TextSpan(
        text: _romanNumerals[house],
        style: TextStyle(
          color: isLagna ? textColor : textColor.withOpacity(0.6),
          fontSize: baseFontSize * (isLagna ? 1.15 : 1.0),
          fontWeight: isLagna ? FontWeight.bold : FontWeight.w600,
          fontStyle: FontStyle.italic,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    housePainter.layout();

    // === Sign Abbreviation ===
    final signPainter = TextPainter(
      text: TextSpan(
        text: signAbbr,
        style: TextStyle(
          color: textColor.withOpacity(0.5),
          fontSize: baseFontSize * 0.65,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    signPainter.layout();

    // Calculate total height for vertical centering
    final spacing = size * 0.006;
    double totalHeight = housePainter.height + spacing + signPainter.height;

    if (planets.isNotEmpty) {
      totalHeight += spacing + baseFontSize * 0.8;
    }

    double yOffset = center.dy - totalHeight / 2;

    // Draw house Roman numeral
    housePainter.paint(
      canvas,
      Offset(center.dx - housePainter.width / 2, yOffset),
    );
    yOffset += housePainter.height + spacing;

    // Draw sign abbreviation
    signPainter.paint(
      canvas,
      Offset(center.dx - signPainter.width / 2, yOffset),
    );
    yOffset += signPainter.height + spacing;

    // === Planets ===
    if (planets.isNotEmpty) {
      final planetStr = planets.map((p) {
        return p.isRetrograde ? '${p.abbreviation}(R)' : p.abbreviation;
      }).join(' ');

      final planetPainter = TextPainter(
        text: TextSpan(
          text: planetStr,
          style: TextStyle(
            color: textColor,
            fontSize: baseFontSize * 0.65,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 2,
        textAlign: TextAlign.center,
      );

      // Limit width to prevent overflow in small regions
      final maxWidth = isCorner ? size * 0.12 : (isSide ? size * 0.14 : size * 0.18);
      planetPainter.layout(maxWidth: maxWidth);

      planetPainter.paint(
        canvas,
        Offset(center.dx - planetPainter.width / 2, yOffset),
      );
    }
  }

  @override
  bool shouldRepaint(covariant KundaliPainter oldDelegate) {
    return oldDelegate.kundaliData != kundaliData ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.textColor != textColor ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}
