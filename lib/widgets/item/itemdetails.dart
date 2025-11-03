
// /Users/macbookpro/Desktop/Projects/Flutter_Projects/medimart/lib/widgets/product_details/product_detail_screen.dart
//
// import 'package:flutter/material.dart';
// import '../../models/device.dart';
// import '../../models/cartitem.dart';
// import '../../models/cart.dart';
//
// class ProductDetailScreen extends StatelessWidget {
//   final Device device;
//
//   const ProductDetailScreen({super.key, required this.device});
//
//   void addToCart(BuildContext context) {
//     final existingItem = cartItems.firstWhere(
//           (item) => item.device.id == device.id,
//       orElse: () => CartItem(device: device, quantity: 0),
//     );
//
//     if (existingItem.quantity > 0) {
//       existingItem.quantity++;
//     } else {
//       cartItems.add(CartItem(device: device));
//     }
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Added to cart')),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(device.name),
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Local placeholder image
//             Image.asset(
//               'assets/images/default_device.png',
//               height: 200,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//             const SizedBox(height: 16),
//             Text(
//               device.name,
//               style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             Text(
//               device.category,
//               style: const TextStyle(color: Colors.grey),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               'Rs. ${device.price}',
//               style: const TextStyle(fontSize: 20, color: Colors.green),
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'Description',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               'This is a detailed description of the medical device. It includes usage instructions, features, compatibility info, and safety precautions.',
//               style: TextStyle(fontSize: 16),
//             ),
//             const SizedBox(height: 30),
//             Center(
//               child: ElevatedButton.icon(
//                 onPressed: () => addToCart(context),
//                 icon: const Icon(Icons.add_shopping_cart),
//                 label: const Text('Add to Cart'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue,
//                   padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   textStyle: const TextStyle(fontSize: 16),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// /Users/macbookpro/Desktop/Projects/Flutter_Projects/medimart/lib/widgets/product_details/product_detail_screen.dart


import 'package:flutter/material.dart';
import '../../models/device.dart';
import '../../models/cartdata.dart'; // ✅ CartItem & CartData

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
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // ✅ Check if the device is already in cart
                    final indexInCart = CartData.cartItems
                        .indexWhere((c) => c.device.id == device.id);

                    if (indexInCart != -1) {
                      // Already in cart → increment quantity
                      CartData.cartItems[indexInCart].quantity += 1;
                    } else {
                      // Not in cart → add new CartItem
                      CartData.cartItems.add(CartItem(
                        device: device,
                        quantity: 1,
                      ));
                    }

                    // ✅ Show confirmation
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${device.name} added to cart'),
                        duration: const Duration(seconds: 1),
                      ),
                    );

                    // Optional: Navigate to CartScreen
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (_) => const CartScreen()),
                    // );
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
