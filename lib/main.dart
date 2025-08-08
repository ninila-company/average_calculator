
import 'package:flutter/material.dart';

void main() {
  runApp(const StockAverageCalculatorApp());
}

class StockAverageCalculatorApp extends StatelessWidget {
  const StockAverageCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stock Average Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _k1Controller = TextEditingController();
  final _c1Controller = TextEditingController();
  final _k2Controller = TextEditingController();
  final _c2Controller = TextEditingController();

  double _resultPrice = 0.0;
  double _cost1 = 0.0;

  void _calculateAveragePrice() {
    final double k1 = double.tryParse(_k1Controller.text) ?? 0;
    final double c1 = double.tryParse(_c1Controller.text) ?? 0;
    final double k2 = double.tryParse(_k2Controller.text) ?? 0;
    final double c2 = double.tryParse(_c2Controller.text) ?? 0;

    final totalQuantity = k1 + k2;

    if (totalQuantity == 0) {
      setState(() {
        _resultPrice = 0.0;
      });
      return;
    }

    final newAverage = (k1 * c1 + k2 * c2) / totalQuantity;

    setState(() {
      _resultPrice = newAverage;
    });
  }

  void _clearFields() {
    _k1Controller.clear();
    _c1Controller.clear();
    _k2Controller.clear();
    _c2Controller.clear();
    setState(() {
      _resultPrice = 0.0;
    });
  }

  void _calculateCost1() {
    final double k1 = double.tryParse(_k1Controller.text) ?? 0;
    final double c1 = double.tryParse(_c1Controller.text) ?? 0;
    setState(() {
      _cost1 = k1 * c1;
    });
  }

  @override
  void initState() {
    super.initState();
    _k1Controller.addListener(_calculateCost1);
    _c1Controller.addListener(_calculateCost1);
  }

  @override
  void dispose() {
    // Очищаем контроллеры, когда виджет удаляется
    _k1Controller.removeListener(_calculateCost1);
    _c1Controller.removeListener(_calculateCost1);
    _k1Controller.dispose();
    _c1Controller.dispose();
    _k2Controller.dispose();
    _c2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор усреднения цены акции'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(_k1Controller, 'Количество акций, шт'),
              const SizedBox(height: 12),
              _buildTextField(_c1Controller, 'Цена акции, шт'),
              const SizedBox(height: 8),
              Text(
                'Стоимость: ${_cost1.toStringAsFixed(2)} руб.',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.end,
              ),
              const SizedBox(height: 12),
              _buildTextField(_k2Controller, 'Количество акций докупаемых, шт'),
              const SizedBox(height: 12),
              _buildTextField(_c2Controller, 'Цена акции докупаемой, шт'),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: _calculateAveragePrice,
                    child: const Text('Рассчитать'),
                  ),
                  OutlinedButton(
                    onPressed: _clearFields,
                    child: const Text('Очистить'),
                  )
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Цена акции после усреднения, руб: ${_resultPrice.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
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
