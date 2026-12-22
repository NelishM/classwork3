import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _firstNumberController = TextEditingController();
  final _secondNumberController = TextEditingController();
  String _operator = '+';
  String? _result;

  @override
  void dispose() {
    _firstNumberController.dispose();
    _secondNumberController.dispose();
    super.dispose();
  }

  void _calculate() {
    final firstNumber = double.tryParse(_firstNumberController.text);
    final secondNumber = double.tryParse(_secondNumberController.text);
    if (firstNumber == null || secondNumber == null) {
      setState(() => _result = 'Please enter two numbers.');
      return;
    }

    if (_operator == '/' && secondNumber == 0) {
      setState(() => _result = 'You cannot divide by zero.');
      return;
    }

    final answer = switch (_operator) {
      '+' => firstNumber + secondNumber,
      '-' => firstNumber - secondNumber,
      '×' => firstNumber * secondNumber,
      _ => firstNumber / secondNumber,
    };
    setState(() => _result = 'Answer: $answer');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(
          controller: _firstNumberController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Number 1',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _operator,
          decoration: const InputDecoration(
            labelText: 'Choose a math sign',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: '+', child: Text('Add')),
            DropdownMenuItem(value: '-', child: Text('Subtract')),
            DropdownMenuItem(value: '×', child: Text('Multiply')),
            DropdownMenuItem(value: '/', child: Text('Divide')),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _operator = value);
          },
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _secondNumberController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Number 2',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: _calculate, child: const Text('Calculate')),
        if (_result != null) ...[
          const SizedBox(height: 16),
          Text(_result!, style: Theme.of(context).textTheme.titleMedium),
        ],
      ],
    );
  }
}
