/// A simple list of favorite device IDs
// final List<String> favoriteDeviceIds = [];


import 'package:flutter/material.dart';
import 'package:medimart/models/favoritesdata.dart';
import 'package:medimart/models/device.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Device> favorites = FavoritesData.favoriteItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites ❤️'),
        backgroundColor: Colors.deepPurple,
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text('No favorites yet!',
            style: TextStyle(fontSize: 16, color: Colors.grey)),
      )
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final device = favorites[index];
          return ListTile(
            leading: Icon(device.icon, color: Colors.deepPurple),
            title: Text(device.name),
            subtitle: Text('${device.category} • ₹${device.price}'),
          );
        },
      ),
    );
  }
}
