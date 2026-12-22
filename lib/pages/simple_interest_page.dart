import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _calculateInterest() {
    final principal = double.tryParse(_principalController.text);
    final rate = double.tryParse(_rateController.text);
    final time = double.tryParse(_timeController.text);
    if (principal == null || rate == null || time == null) {
      setState(() => _result = 'Please fill in all three boxes with numbers.');
      return;
    }

    final interest = principal * rate * time / 100;
    setState(() => _result = 'Interest earned: $interest');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _numberField(_principalController, 'Money amount'),
        const SizedBox(height: 16),
        _numberField(_rateController, 'Interest rate (%)'),
        const SizedBox(height: 16),
        _numberField(_timeController, 'Number of years'),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: _calculateInterest,
          child: const Text('Find Interest'),
        ),
        if (_result != null) ...[
          const SizedBox(height: 16),
          Text(_result!, style: Theme.of(context).textTheme.titleMedium),
        ],
      ],
    );
  }

  Widget _numberField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
