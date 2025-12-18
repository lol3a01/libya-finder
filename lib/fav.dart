import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 4, 134, 4),
        title: const Text("المفضلة", style: TextStyle(color: Colors.white)),
      ),

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 4, 134, 4).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            "لا توجد أماكن مفضلة حتى الآن",
            style: TextStyle(
              fontSize: 18,
              color: Color.fromARGB(255, 4, 134, 4),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}