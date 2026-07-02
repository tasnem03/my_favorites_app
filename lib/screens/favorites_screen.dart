 import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key}); // الاسم أصبح صحيحاً 100%

  @override
  Widget build(BuildContext context) {
    final mockFavorites = [
      {'title': 'My Favorite Item 1'},
      {'title': 'My Favorite Item 2'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        itemCount: mockFavorites.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.favorite, color: Colors.red),
              title: Text(mockFavorites[index]['title']!),
            ),
          );
        },
      ),
    );
  }
}