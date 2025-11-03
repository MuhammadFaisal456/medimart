

// import 'package:flutter/material.dart';
// import '../models/cartdata.dart';
// import '../models/cartitem.dart';
// import '../views/orders/orderlogs.dart'; // import OrdersScreen
//
// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});
//
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }
//
// class _CartScreenState extends State<CartScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.deepPurple, Colors.black],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 const Text(
//                   'Your Cart',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//
//                 // Cart items list
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: CartData.cartItems.length,
//                     itemBuilder: (context, index) {
//                       final CartItem item = CartData.cartItems[index];
//                       return Container(
//                         margin: const EdgeInsets.symmetric(vertical: 8),
//                         padding: const EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                             colors: [Colors.deepPurple, Colors.black],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(16),
//                           boxShadow: const [
//                             BoxShadow(
//                               color: Colors.black26,
//                               blurRadius: 4,
//                               offset: Offset(2, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Icon(item.device.icon, color: Colors.white, size: 36),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   item.device.name,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   'Rs ${item.device.price}',
//                                   style: const TextStyle(
//                                     color: Colors.white70,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 IconButton(
//                                   onPressed: () {
//                                     setState(() {
//                                       if (item.quantity > 1) item.quantity--;
//                                     });
//                                   },
//                                   icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
//                                 ),
//                                 Text(
//                                   '${item.quantity}',
//                                   style: const TextStyle(
//                                       color: Colors.white, fontWeight: FontWeight.bold),
//                                 ),
//                                 IconButton(
//                                   onPressed: () {
//                                     setState(() {
//                                       item.quantity++;
//                                     });
//                                   },
//                                   icon: const Icon(Icons.add_circle_outline, color: Colors.white),
//                                 ),
//                               ],
//                             ),
//                             IconButton(
//                               icon: const Icon(Icons.delete, color: Colors.redAccent),
//                               onPressed: () {
//                                 setState(() {
//                                   CartData.cartItems.removeAt(index);
//                                 });
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: Text('${item.device.name} removed from cart'),
//                                     duration: const Duration(seconds: 1),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // Place Order button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.greenAccent,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: () {
//                       if (CartData.cartItems.isEmpty) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text('Your cart is empty!'),
//                             duration: Duration(seconds: 2),
//                           ),
//                         );
//                         return;
//                       }
//
//                       // Navigate to OrdersScreen and pass cart items
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => OrdersScreen(
//                             orders: List<CartItem>.from(CartData.cartItems),
//                           ),
//                         ),
//                       );
//
//                       // Optional: clear cart after placing order
//                       setState(() {
//                         CartData.cartItems.clear();
//                       });
//
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Order placed successfully!'),
//                           duration: Duration(seconds: 2),
//                         ),
//                       );
//                     },
//                     child: const Text(
//                       'Place Order',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 12),
//
//                 // Checkout button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.pinkAccent,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Proceeding to checkout...'),
//                           duration: Duration(seconds: 1),
//                         ),
//                       );
//                     },
//                     child: const Text(
//                       'Checkout',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../models/cartdata.dart';
import '../models/cartitem.dart';
import '../models/order.dart';
import 'orderlogs.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.black],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  'Your Cart',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),

                // Cart items list
                Expanded(
                  child: ListView.builder(
                    itemCount: CartData.cartItems.length,
                    itemBuilder: (context, index) {
                      final CartItem item = CartData.cartItems[index];
                      return Container(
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(item.device.icon, color: Colors.white, size: 36),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.device.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Rs ${item.device.price}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (item.quantity > 1) item.quantity--;
                                    });
                                  },
                                  icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
                                ),
                                Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                      color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      item.quantity++;
                                    });
                                  },
                                  icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () {
                                setState(() {
                                  CartData.cartItems.removeAt(index);
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${item.device.name} removed from cart'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Place Order button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (CartData.cartItems.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Your cart is empty!'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }

                      // Calculate total
                      double total = 0;
                      for (var item in CartData.cartItems) {
                        total += item.device.price * item.quantity;
                      }

                      // Create order
                      OrderLogs.orders.add(
                        Order(
                          items: List<CartItem>.from(CartData.cartItems),
                          totalAmount: total,
                          dateTime: DateTime.now(),
                        ),
                      );

                      setState(() {
                        CartData.cartItems.clear();
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Order placed successfully!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: const Text(
                      'Place Order',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

