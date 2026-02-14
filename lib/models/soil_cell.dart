// models/soil_cell.dart

enum SoilParameter {
  moisture,
  pH,
  nitrogen,
  phosphorus,
  potassium,
}

class SoilCell {
  final int row;
  final int col;

  final double moisture;
  final double pH;
  final double nitrogen;
  final double phosphorus;
  final double potassium;

  SoilCell({
    required this.row,
    required this.col,
    required this.moisture,
    required this.pH,
    required this.nitrogen,
    required this.phosphorus,
    required this.potassium,
  });

  double getValue(SoilParameter parameter) {
    switch (parameter) {
      case SoilParameter.moisture:
        return moisture;
      case SoilParameter.pH:
        return pH;
      case SoilParameter.nitrogen:
        return nitrogen;
      case SoilParameter.phosphorus:
        return phosphorus;
      case SoilParameter.potassium:
        return potassium;
    }
  }
}
