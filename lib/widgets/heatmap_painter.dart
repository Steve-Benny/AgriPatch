// widgets/heatmap_painter.dart

import 'package:flutter/material.dart';
import '../models/soil_cell.dart';

class HeatmapPainter extends CustomPainter {
  final List<SoilCell> cells;
  final int rows;
  final int cols;
  final SoilParameter parameter;

  HeatmapPainter({
    required this.cells,
    required this.rows,
    required this.cols,
    required this.parameter,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double cellWidth = size.width / cols;
    final double cellHeight = size.height / rows;

    final borderPaint = Paint()
      ..color = Colors.black12
      ..style = PaintingStyle.stroke;

    for (final cell in cells) {
      final value = cell.getValue(parameter);

      final paint = Paint()
        ..color = _getColor(parameter, value);

      final rect = Rect.fromLTWH(
        cell.col * cellWidth,
        cell.row * cellHeight,
        cellWidth,
        cellHeight,
      );

      canvas.drawRect(rect, paint);
      canvas.drawRect(rect, borderPaint);
    }
  }

  Color _getColor(SoilParameter parameter, double value) {
    switch (parameter) {
      case SoilParameter.moisture:
        if (value < 30) return Colors.red;
        if (value < 60) return Colors.yellow;
        return Colors.green;

      case SoilParameter.pH:
        if (value < 6.0) return Colors.red;
        if (value <= 7.5) return Colors.green;
        return Colors.orange;

      case SoilParameter.nitrogen:
        if (value < 40) return Colors.red;
        if (value < 80) return Colors.yellow;
        return Colors.green;

      case SoilParameter.phosphorus:
        if (value < 30) return Colors.red;
        if (value < 60) return Colors.yellow;
        return Colors.green;

      case SoilParameter.potassium:
        if (value < 40) return Colors.red;
        if (value < 80) return Colors.yellow;
        return Colors.green;
    }
  }

  @override
  bool shouldRepaint(covariant HeatmapPainter oldDelegate) {
    return oldDelegate.parameter != parameter ||
        oldDelegate.cells != cells;
  }
}
