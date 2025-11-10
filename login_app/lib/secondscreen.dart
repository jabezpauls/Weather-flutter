import 'package:flutter/material.dart';
import 'main.dart';

class SecondScreen extends StatelessWidget {
  final String userName;
  const SecondScreen({super.key, required this.userName});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Dashboard", textAlign: TextAlign.center),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 21, 110, 243),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome, $userName!",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 168, 216, 255),
    );
  }
}
