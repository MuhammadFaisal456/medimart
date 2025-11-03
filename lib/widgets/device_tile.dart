// device_tile.dart
//
// import 'package:flutter/material.dart';
// import 'package:medimart/models/device.dart';
// import 'package:medimart/widgets/item/itemdetails.dart';
//
//
// class DeviceTile extends StatelessWidget {
//   final Device device;
//   final VoidCallback onAddToCart;
//
//   const DeviceTile({
//     super.key,
//     required this.device,
//     required this.onAddToCart,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // ✅ Navigate to item details page
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ItemDetails(device: device),
//           ),
//         );
//       },
//       child: Card(
//         margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Colors.deepPurple, Colors.black],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.deepPurple.withOpacity(0.3),
//                 blurRadius: 6,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: ListTile(
//             contentPadding:
//             const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//             leading: Icon(device.icon, size: 40, color: Colors.white),
//             title: Text(
//               device.name,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             subtitle: Text(
//               '${device.category} • ₹${device.price}',
//               style: TextStyle(
//                 color: Colors.white.withOpacity(0.8),
//               ),
//             ),
//             trailing: IconButton(
//               icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
//               onPressed: onAddToCart, // ✅ Adds to cart without blocking navigation
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//



// import 'package:flutter/material.dart';
// import 'package:medimart/models/device.dart';
// import 'package:medimart/models/cartitem.dart';
// import 'package:medimart/models/cartdata.dart';
// import 'package:medimart/models/favoritesdata.dart';
// import 'package:medimart/views/cart.dart';
// import 'package:medimart/views/favorites.dart';
//
// class DeviceTile extends StatelessWidget {
//   final Device device;
//   final VoidCallback onAddToCart;
//
//   const DeviceTile({
//     super.key,
//     required this.device,
//     required this.onAddToCart,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // ✅ Navigate to item details page
//         Navigator.pushNamed(context, '/itemdetails', arguments: device);
//       },
//       child: Card(
//         margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Colors.deepPurple, Colors.black],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.deepPurple.withOpacity(0.3),
//                 blurRadius: 6,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Icon(device.icon, size: 40, color: Colors.white),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // ✅ Smaller font for device name
//                         Text(
//                           device.name,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           '${device.category} • ₹${device.price}',
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.8),
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
//                     onPressed: () {
//                       // ✅ Add item to cart
//                       final indexInCart = CartData.cartItems
//                           .indexWhere((c) => c.device.id == device.id);
//
//                       if (indexInCart != -1) {
//                         CartData.cartItems[indexInCart].quantity += 1;
//                       } else {
//                         CartData.cartItems
//                             .add(CartItem(device: device, quantity: 1));
//                       }
//
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text('${device.name} added to cart'),
//                           duration: const Duration(seconds: 1),
//                         ),
//                       );
//
//                       // ✅ Navigate to Cart screen
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => const CartScreen()),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//               // ❤️ Favorite button under Add to Cart
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: TextButton.icon(
//                   onPressed: () {
//                     if (!FavoritesData.favoriteItems.contains(device)) {
//                       FavoritesData.favoriteItems.add(device);
//
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text('${device.name} added to favorites ❤️'),
//                           duration: const Duration(seconds: 1),
//                         ),
//                       );
//                     }
//
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => const FavoritesScreen()),
//                     );
//                   },
//                   icon: const Icon(Icons.favorite_border, color: Colors.pinkAccent),
//                   label: const Text(
//                     "Add to Favorites",
//                     style: TextStyle(color: Colors.white, fontSize: 12),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:medimart/models/device.dart';
// import 'package:medimart/models/cartitem.dart';
// import 'package:medimart/models/cartdata.dart';
// import 'package:medimart/views/cart.dart';
//
// class ItemDetails extends StatelessWidget {
//   final Device device;
//
//   const ItemDetails({super.key, required this.device});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(device.name),
//         backgroundColor: Colors.deepPurple,
//         centerTitle: true,
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.deepPurple, Colors.black],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Icon(
//                   device.icon,
//                   color: Colors.white,
//                   size: 100,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Center(
//                 child: Text(
//                   device.name,
//                   style: const TextStyle(
//                     fontSize: 20, // ✅ smaller font size
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Center(
//                 child: Text(
//                   '${device.category} • ₹${device.price}',
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.8),
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 40),
//
//               // ✅ Add to Cart Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   icon: const Icon(Icons.shopping_cart, color: Colors.white),
//                   label: const Text(
//                     'Add to Cart',
//                     style: TextStyle(color: Colors.white, fontSize: 16),
//                   ),
//                   onPressed: () {
//                     final indexInCart = CartData.cartItems
//                         .indexWhere((c) => c.device.id == device.id);
//
//                     if (indexInCart != -1) {
//                       CartData.cartItems[indexInCart].quantity += 1;
//                     } else {
//                       CartData.cartItems
//                           .add(CartItem(device: device, quantity: 1));
//                     }
//
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text('${device.name} added to cart'),
//                         duration: const Duration(seconds: 1),
//                       ),
//                     );
//
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CartScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//
//               const SizedBox(height: 16),
//
//               // ✅ Add to Favorites Button (Heart)
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.pinkAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   icon: const Icon(Icons.favorite_border, color: Colors.white),
//                   label: const Text(
//                     'Add to Favorites',
//                     style: TextStyle(color: Colors.white, fontSize: 16),
//                   ),
//                   onPressed: () {
//                     // Navigate to Favorites screen (you can build it later)
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text('${device.name} added to favorites ❤️'),
//                         duration: const Duration(seconds: 1),
//                       ),
//                     );
//                     // Example navigation:
//                     // Navigator.push(context,
//                     //   MaterialPageRoute(builder: (context) => const FavoritesScreen()));
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//


// import 'package:flutter/material.dart';
// import 'package:medimart/models/device.dart';
// import 'package:medimart/views/itemdetails.dart';
//
// class DeviceTile extends StatelessWidget {
//   final Device device;
//   final VoidCallback onAddToCart;
//
//   const DeviceTile({
//     super.key,
//     required this.device,
//     required this.onAddToCart,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: Icon(device.icon, color: Colors.deepPurple, size: 36),
//         title: Text(
//           device.name,
//           style: const TextStyle(fontWeight: FontWeight.w600),
//         ),
//         subtitle: Text('₹${device.price}'),
//         trailing: IconButton(
//           icon: const Icon(Icons.add_shopping_cart, color: Colors.deepPurple),
//           onPressed: onAddToCart,
//         ),
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ItemDetails(device: device),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:medimart/models/device.dart';
import 'package:medimart/views/itemdetails.dart';

class DeviceTile extends StatelessWidget {
  final Device device;
  final VoidCallback onAddToCart;
  final VoidCallback onToggleFavorite;
  final bool isFavorite;

  const DeviceTile({
    super.key,
    required this.device,
    required this.onAddToCart,
    required this.onToggleFavorite,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ItemDetails(device: device),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.deepPurple, Colors.black],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ✅ First line: Device name
            Text(
              device.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),

            // ✅ Second line: icon, price, favorite, cart
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(device.icon, color: Colors.white, size: 32),
                Text(
                  'Rs ${device.price}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.pinkAccent,
                  ),
                  onPressed: onToggleFavorite,
                ),
                IconButton(
                  icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                  onPressed: onAddToCart,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
