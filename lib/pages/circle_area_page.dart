import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class CircleAreaPage extends StatefulWidget {
  const CircleAreaPage({super.key});

  @override
  State<CircleAreaPage> createState() => _CircleAreaPageState();
}

class _CircleAreaPageState extends State<CircleAreaPage> {
  final _radiusController = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _calculateArea() {
    final radius = double.tryParse(_radiusController.text);
    if (radius == null || radius < 0) {
      setState(() => _result = 'Enter a number that is 0 or more.');
      return;
    }
    setState(() => _result = 'Circle area: ${math.pi * radius * radius}');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(
          controller: _radiusController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Circle radius',
            helperText: 'Distance from the center to the edge',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: _calculateArea, child: const Text('Find Area')),
        if (_result != null) ...[
          const SizedBox(height: 16),
          Text(_result!, style: Theme.of(context).textTheme.titleMedium),
        ],
      ],
    );
  }
}
