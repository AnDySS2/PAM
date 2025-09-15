import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const AngleConverterApp());
}

class AngleConverterApp extends StatelessWidget {
  const AngleConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversie unghiuri',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AngleConverterScreen(),
    );
  }
}

class AngleConverterScreen extends StatefulWidget {
  const AngleConverterScreen({super.key});

  @override
  State<AngleConverterScreen> createState() => _AngleConverterScreenState();
}

class _AngleConverterScreenState extends State<AngleConverterScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isDegreeToRadian = true; // true = grade -> radiani
  String _result = "";

  void _convert() {
    setState(() {
      double? value = double.tryParse(_controller.text);
      if (value == null) {
        _result = "Introduceți o valoare numerică validă!";
        return;
      }

      if (_isDegreeToRadian) {
        double radians = value * pi / 180;
        _result = "$value° = ${radians.toStringAsFixed(4)} rad";
      } else {
        double degrees = value * 180 / pi;
        _result = "$value rad = ${degrees.toStringAsFixed(2)}°";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conversie unghiuri"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Introduceți valoarea unghiului",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Grade → Radiani"),
                Switch(
                  value: _isDegreeToRadian,
                  onChanged: (value) {
                    setState(() {
                      _isDegreeToRadian = value;
                    });
                  },
                ),
                const Text("Radiani → Grade"),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert,
              child: const Text("Convertește"),
            ),
            const SizedBox(height: 20),
            Text(
              _result,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
