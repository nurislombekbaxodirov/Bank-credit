import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kredit Kalkulyatori',
      theme: ThemeData(primarySwatch: Colors.green),
      home: CreditCalculator(),
    );
  }
}

class CreditCalculator extends StatefulWidget {
  @override
  _CreditCalculatorState createState() => _CreditCalculatorState();
}

class _CreditCalculatorState extends State<CreditCalculator> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();
  final TextEditingController _termController = TextEditingController();

  double? monthlyPayment;

  void calculatePayment() {
    final double principal = double.tryParse(_amountController.text) ?? 0;
    final double annualRate = double.tryParse(_rateController.text) ?? 0;
    final int months = int.tryParse(_termController.text) ?? 0;

    if (principal <= 0 || annualRate <= 0 || months <= 0) {
      setState(() {
        monthlyPayment = null;
      });
      return;
    }

    final double monthlyRate = annualRate / 12 / 100;
    final double numerator = monthlyRate * pow(1 + monthlyRate, months);
    final double denominator = pow(1 + monthlyRate, months) - 1;
    final double payment = principal * (numerator / denominator);

    setState(() {
      monthlyPayment = payment;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kredit Kalkulyatori')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Kredit summasi (so\'m)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _rateController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Yillik foiz (%)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _termController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Muddat (oy)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculatePayment,
              child: Text('Hisoblash'),
            ),
            SizedBox(height: 20),
            if (monthlyPayment != null)
              Card(
                color: Colors.green[50],
                child: ListTile(
                  title: Text(
                    'Oyiga to‘lov:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${monthlyPayment!.toStringAsFixed(2)} so\'m'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
