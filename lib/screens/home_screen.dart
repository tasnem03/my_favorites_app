 import 'package:flutter/material.dart';
import 'favorites_screen.dart'; // تم تعديل الحرف هنا

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockProducts = [
      {'title': 'Product 1', 'description': 'Description for product 1'},
      {'title': 'Product 2', 'description': 'Description for product 2'},
      {'title': 'Product 3', 'description': 'Description for product 3'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesScreen()), // تم تعديل اسم الكلاس هنا
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: mockProducts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.blueAccent),
              title: Text(mockProducts[index]['title']!),
              subtitle: Text(mockProducts[index]['description']!),
              trailing: const Icon(Icons.favorite_border, color: Colors.red),
            ),
          );
        },
      ),
    );
  }
}