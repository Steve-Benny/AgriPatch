// widgets/heatmap_widget.dart

import 'package:flutter/material.dart';
import '../models/soil_cell.dart';
import 'heatmap_painter.dart';

class HeatmapWidget extends StatelessWidget {
  final List<SoilCell> cells;
  final int rows;
  final int cols;
  final SoilParameter parameter;

  const HeatmapWidget({
    super.key,
    required this.cells,
    required this.rows,
    required this.cols,
    required this.parameter,
  });

  void _handleTap(
      BuildContext context,
      TapUpDetails details,
      BoxConstraints constraints) {

    final cellWidth = constraints.maxWidth / cols;
    final cellHeight = constraints.maxHeight / rows;

    final col = (details.localPosition.dx / cellWidth).floor();
    final row = (details.localPosition.dy / cellHeight).floor();

    try {
      final selected = cells.firstWhere(
        (cell) => cell.row == row && cell.col == col,
      );

      showModalBottomSheet(
        context: context,
        builder: (_) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Grid: (${selected.row}, ${selected.col})",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("Moisture: ${selected.moisture}%"),
              Text("pH: ${selected.pH}"),
              Text("Nitrogen: ${selected.nitrogen}"),
              Text("Phosphorus: ${selected.phosphorus}"),
              Text("Potassium: ${selected.potassium}"),
            ],
          ),
        ),
      );
    } catch (_) {
      // Tap outside valid cell
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTapUp: (details) =>
              _handleTap(context, details, constraints),
          child: CustomPaint(
            size: Size.infinite,
            painter: HeatmapPainter(
              cells: cells,
              rows: rows,
              cols: cols,
              parameter: parameter,
            ),
          ),
        );
      },
    );
  }
}
