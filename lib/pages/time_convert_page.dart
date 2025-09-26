import 'package:flutter/material.dart';

class TimeConvertScreen extends StatefulWidget {
  const TimeConvertScreen({super.key});

  @override
  State<TimeConvertScreen> createState() => _TimeConvertScreenState();
}

class _TimeConvertScreenState extends State<TimeConvertScreen> {
  final TextEditingController _wibController = TextEditingController();
  String? _hasilWib;
  String? _hasilWita;
  String? _hasilWit;

  void _konversiWaktu() {
    // Ambil nilai input
    final input = _wibController.text.trim();

    // Validasi input (harus format HH:mm)
    if (!RegExp(r'^\d{1,2}:\d{2}$').hasMatch(input)) {
      setState(() {
        _hasilWib = _hasilWita = _hasilWit = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Format waktu harus HH:mm, misal 13:45")),
      );
      return;
    }

    // Pisahkan jam dan menit
    final parts = input.split(':');
    int jam = int.parse(parts[0]);
    int menit = int.parse(parts[1]);

    // Pastikan jam valid (0–23)
    if (jam < 0 || jam > 23 || menit < 0 || menit > 59) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Jam tidak valid")),
      );
      return;
    }

    // Hitung perbedaan zona waktu
    final wib = TimeOfDay(hour: jam, minute: menit);
    final wita = TimeOfDay(hour: (jam + 1) % 24, minute: menit);
    final wit = TimeOfDay(hour: (jam + 2) % 24, minute: menit);

    setState(() {
      _hasilWib =
          "${wib.hour.toString().padLeft(2, '0')}:${wib.minute.toString().padLeft(2, '0')}";
      _hasilWita =
          "${wita.hour.toString().padLeft(2, '0')}:${wita.minute.toString().padLeft(2, '0')}";
      _hasilWit =
          "${wit.hour.toString().padLeft(2, '0')}:${wit.minute.toString().padLeft(2, '0')}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Konversi Waktu"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                "Konversi Jam dari WIB ke WITA dan WIT",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _wibController,
                keyboardType: TextInputType.datetime,
                decoration: const InputDecoration(
                  labelText: "Masukkan Jam dalam WIB (HH:mm)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _konversiWaktu,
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
                  "Konversi",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 25),
              if (_hasilWib != null &&
                  _hasilWita != null &&
                  _hasilWit != null) ...[
                const SizedBox(height: 20),
                Text(
                  "WIB  : $_hasilWib",
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  "WITA : $_hasilWita",
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  "WIT  : $_hasilWit",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
