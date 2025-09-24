import 'package:flutter/material.dart';

void main() {
  runApp(const BasicWidgetApp());
}

class BasicWidgetApp extends StatelessWidget {
  const BasicWidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Latihan Basic Widget")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Contoh Tampilan Vertikal & Horizontal",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.home, size: 40, color: Colors.blue),
                  const SizedBox(width: 10),
                  const Text("Ini Icon Home"),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      print("Tombol ditekan");
                    },
                    child: const Text("Klik Saya"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
