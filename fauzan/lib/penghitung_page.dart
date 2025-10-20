import 'package:flutter/material.dart';

class PenghitungPage extends StatefulWidget {
  const PenghitungPage({super.key});

  @override
  State<PenghitungPage> createState() => _PenghitungPageState();
}

class _PenghitungPageState extends State<PenghitungPage> {
  int angka = 0;

  void tambah() => setState(() => angka++);
  void kurang() => setState(() => angka--);
  void reset() => setState(() => angka = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(
        title: const Text("Penghitung"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Nilai Saat Ini", style: TextStyle(fontSize: 20)),
                Text("$angka", style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(onPressed: kurang, icon: const Icon(Icons.remove_circle, size: 40, color: Colors.red)),
                    IconButton(onPressed: reset, icon: const Icon(Icons.refresh, size: 40, color: Colors.orange)),
                    IconButton(onPressed: tambah, icon: const Icon(Icons.add_circle, size: 40, color: Colors.green)),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
