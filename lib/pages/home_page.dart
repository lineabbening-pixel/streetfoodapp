import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> foods = const [
  {"name": "Bakso", "emoji": "🍜"},
  {"name": "Mie Ayam", "emoji": "🍝"},
  {"name": "Sate", "emoji": "🍢"},
  {"name": "Nasi Goreng", "emoji": "🍛"},
  {"name": "Burger", "emoji": "🍔"},
  {"name": "Pizza", "emoji": "🍕"},
  {"name": "Ayam Goreng", "emoji": "🍗"},
  {"name": "Martabak", "emoji": "🥞"},
  {"name": "Es Teh", "emoji": "🧋"},
  {"name": "Jus Jeruk", "emoji": "🍊"},
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Street Food"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
            child: ListTile(
              leading: Text(
                foods[index]["emoji"]!,
                style: const TextStyle(fontSize: 30),
              ),
              title: Text(
                foods[index]["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("Street Food Favorite"),
            ),
          );
        },
      ),
    );
  }
}