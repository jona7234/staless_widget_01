import 'package:flutter/material.dart';
import 'dart:io';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("INFORMACION PERSONAL",),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              exit(0);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Image.network(
                "https://cdn.ufidelitas.ac.cr/wp-content/uploads/2019/11/07082250/sistemas-web.jpg", 
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            // Información personal
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  "JONATHAN PUELLO",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text("ESTUDIANTE DE SISTEMAS"),
                Text("3136367892"),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.code),
            label: "GITHUB",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: "LINKEDIN",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "TWITTER",
          ),
        ],
      ),
    );
  }
}
