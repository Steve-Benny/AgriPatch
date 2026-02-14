// data/mock_data.dart

import 'dart:math';
import '../models/soil_cell.dart';

List<SoilCell> generateMockGrid(int rows, int cols) {
  final random = Random();
  List<SoilCell> cells = [];

  for (int row = 0; row < rows; row++) {
    for (int col = 0; col < cols; col++) {
      cells.add(
        SoilCell(
          row: row,
          col: col,
          moisture: 20 + random.nextDouble() * 60,   // 20–80%
          pH: 5 + random.nextDouble() * 3,           // 5–8
          nitrogen: 20 + random.nextDouble() * 80,   // 20–100
          phosphorus: 20 + random.nextDouble() * 80,
          potassium: 20 + random.nextDouble() * 80,
        ),
      );
    }
  }

  return cells;
}
