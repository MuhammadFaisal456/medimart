import 'package:flutter/material.dart';
import 'package:medimart/models/device.dart';
// import 'package:medimart/models/cartdata.dart'; // ✅ CartItem & CartData
import 'package:medimart/views/cart.dart'; // ✅ CartScreen
import 'package:medimart/models/cartdata.dart'; // ✅ CartItem & CartData


class ItemDetails extends StatelessWidget {
  final Device device;

  const ItemDetails({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(device.name),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Icon(
                  device.icon,
                  size: 120,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                device.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                device.category,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Price: ₹${device.price}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                  label: const Text(
                    'Add to Cart',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // ✅ Add or update cart item
                    final indexInCart = CartData.cartItems
                        .indexWhere((c) => c.device.id == device.id);

                    if (indexInCart != -1) {
                      CartData.cartItems[indexInCart].quantity += 1;
                    } else {
                      CartData.cartItems.add(CartItem(device: device, quantity: 1));
                    }

                    // ✅ Show confirmation
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${device.name} added to cart'),
                        duration: const Duration(seconds: 1),
                      ),
                    );

                    // ✅ Navigate to cart screen
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const CartScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
