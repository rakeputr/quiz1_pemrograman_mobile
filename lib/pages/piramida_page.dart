import 'package:flutter/material.dart';

class PiramidaScreen extends StatefulWidget {
  const PiramidaScreen({super.key});

  @override
  State<PiramidaScreen> createState() => _PiramidaScreenState();
}

class _PiramidaScreenState extends State<PiramidaScreen> {
  final TextEditingController _alasController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();

  double? _volume;
  double? _keliling;

  void _hitungPiramida() {
    double alas = double.tryParse(_alasController.text) ?? 0;
    double tinggi = double.tryParse(_tinggiController.text) ?? 0;

    setState(() {
      _volume = (1 / 3) * alas * alas * tinggi;
      _keliling = 4 * alas;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hitung Piramida"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Hitung Volume dan Keliling Piramida",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Input alas
              TextField(
                controller: _alasController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Panjang Alas (cm)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              // Input tinggi
              TextField(
                controller: _tinggiController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Tinggi (cm)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: _hitungPiramida,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey.shade300,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40.0, vertical: 12.0),
                ),
                child: const Text(
                  "Hitung",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),

              if (_volume != null && _keliling != null) ...[
                if (_volume != null && _keliling != null) ...[
                  const SizedBox(height: 20),
                  Text(
                    "Volume: ${_volume!.toStringAsFixed(2)} cm³",
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Keliling: ${_keliling!.toStringAsFixed(2)} cm",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
