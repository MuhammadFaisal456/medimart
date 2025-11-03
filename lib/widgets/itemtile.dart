import 'package:flutter/material.dart';
import 'package:medimart/models/device.dart';
import '../views/itemdetails.dart';

class ItemTile extends StatelessWidget {
  final Device device;
  final VoidCallback onAddToCartLocal;
  final VoidCallback onAddToCartFirestore;
  final VoidCallback onToggleFavoriteLocal;
  final VoidCallback onToggleFavoriteFirestore;
  final bool isFavorite;

  const ItemTile({
    super.key,
    required this.device,
    required this.onAddToCartLocal,
    required this.onAddToCartFirestore,
    required this.onToggleFavoriteLocal,
    required this.onToggleFavoriteFirestore,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ItemDetails(device: device),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.deepPurple, Colors.black],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Device name
              Text(
                device.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              // Second line: icon, price, favorites, cart
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(device.icon, color: Colors.white, size: 36),
                  Text(
                    'Rs ${device.price}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.redAccent,
                    ),
                    onPressed: () {
                      onToggleFavoriteLocal();
                      onToggleFavoriteFirestore();
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                    onPressed: () {
                      onAddToCartLocal();
                      onAddToCartFirestore();
                    },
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
