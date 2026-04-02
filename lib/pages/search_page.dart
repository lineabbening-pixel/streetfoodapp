import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final List<Map<String, String>> foods = [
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

  List<Map<String, String>> filteredFoods = [];

  @override
  void initState() {
    super.initState();
    filteredFoods = foods;
  }

  void searchFood(String query) {
    final results = foods.where((food) {
      final name = food["name"]!.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input);
    }).toList();

    setState(() {
      filteredFoods = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: searchFood,
              decoration: InputDecoration(
                hintText: "Cari makanan...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: filteredFoods.isEmpty
                  ? const Center(child: Text("Makanan tidak ditemukan 😢"))
                  : ListView.builder(
                      itemCount: filteredFoods.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: Text(
                              filteredFoods[index]["emoji"]!,
                              style: const TextStyle(fontSize: 30),
                            ),
                            title: Text(filteredFoods[index]["name"]!),
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}