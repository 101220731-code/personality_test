import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  final void Function() startTest;
  const StartScreen(this.startTest, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 138, 10, 189),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Discover Your Personality Type!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("❤️", style: TextStyle(fontSize: 35)),
                SizedBox(width: 10),
                Text("🗺️", style: TextStyle(fontSize: 35)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("📅", style: TextStyle(fontSize: 35)),
                SizedBox(width: 10),
                Text("🧠", style: TextStyle(fontSize: 35)),
              ],
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: startTest,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Colors.white,
              ),
              child: Text(
                "Start Text",
                style: TextStyle(fontSize: 18, color: Colors.blueGrey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
