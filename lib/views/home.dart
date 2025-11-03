//
// home.dart
//
import 'package:flutter/material.dart';
import '../../widgets/device_tile.dart';
import '../../models/device.dart';
import '../../models/sampleDevices.dart';
import '../../models/cartdata.dart'; // ✅ CartItem & CartData

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ✅ Track favorite devices by their ID
  final Set<String> _favoriteDeviceIds = {};

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final double cardWidth = (screenWidth - 40) / 4;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCategoryCard('Monitoring', '🩺', cardWidth),
                    _buildCategoryCard('Mobility', '🦽', cardWidth),
                    _buildCategoryCard('Respiratory', '💨', cardWidth),
                    _buildCategoryCard('Diabetes', '🧪', cardWidth),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'Popular Devices',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: sampleDevices.length,
                  itemBuilder: (context, index) {
                    final Device device = sampleDevices[index];
                    final isFavorite = _favoriteDeviceIds.contains(device.id);

                    return DeviceTile(
                      device: device,
                      onAddToCart: () {
                        final indexInCart = CartData.cartItems
                            .indexWhere((c) => c.device.id == device.id);

                        if (indexInCart != -1) {
                          CartData.cartItems[indexInCart].quantity += 1;
                        } else {
                          CartData.cartItems
                              .add(CartItem(device: device, quantity: 1));
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${device.name} added to cart'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      onToggleFavorite: () {
                        setState(() {
                          if (isFavorite) {
                            _favoriteDeviceIds.remove(device.id);
                          } else {
                            _favoriteDeviceIds.add(device.id);
                          }
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isFavorite
                                ? '${device.name} removed from favorites'
                                : '${device.name} added to favorites ❤️'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      isFavorite: isFavorite,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(String name, String emoji, double width) {
    return Container(
      width: width,
      height: 70,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.deepPurple, Colors.black],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(1, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
