import 'package:agripatch/models/soil_cell.dart';
import 'package:agripatch/widgets/heatmap_widget.dart';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';


class HeatmapPage extends StatefulWidget {
  const HeatmapPage({super.key});

  @override
  State<HeatmapPage> createState() => _HeatmapPageState();
}

class _HeatmapPageState extends State<HeatmapPage> {

  SoilParameter selected = SoilParameter.moisture;
  late List<SoilCell> fieldData;

  @override
  @override
  void initState() {
    super.initState();
    fieldData = generateMockGrid(10, 10); // 10x10 grid
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Field Heatmap")),
      body: Column(
        children: [
          DropdownButton<SoilParameter>(
            value: selected,
            onChanged: (value) {
              setState(() => selected = value!);
            },
            items: SoilParameter.values.map((param) {
              return DropdownMenuItem(
                value: param,
                child: Text(param.name.toUpperCase()),
              );
            }).toList(),
          ),
          Expanded(
            child: HeatmapWidget(
              cells: fieldData,
              rows: 10,
              cols: 10,
              parameter: selected,
            ),
          ),
          _legend()
        ],
      ),
    );
  }

  Widget _legend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _LegendItem(color: Colors.red, label: "Low"),
        _LegendItem(color: Colors.yellow, label: "Moderate"),
        _LegendItem(color: Colors.green, label: "Optimal"),
      ],
    );
  }
}


class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 20, height: 20, color: color),
        const SizedBox(width: 5),
        Text(label),
      ],
    );
  }
}
