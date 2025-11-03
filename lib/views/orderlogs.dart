// import 'package:flutter/material.dart';
// import '../../models/cartItem.dart';
//
// class OrdersScreen extends StatelessWidget {
//   const OrdersScreen({Key? key}) : super(key: key);
//
//   // Example order data (replace with actual orders later)
//   final List<CartItem> orders = const [];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Orders')),
//       body: orders.isEmpty
//           ? const Center(child: Text('No orders yet'))
//           : ListView.builder(
//         itemCount: orders.length,
//         itemBuilder: (context, index) {
//           final order = orders[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: ListTile(
//               leading: Icon(order.device.icon, size: 40),
//               title: Text(order.device.name),
//               subtitle: Text(
//                   'Qty: ${order.quantity} - ₹${order.device.price * order.quantity}'),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


// order_history_screen.dart
//
// import 'package:flutter/material.dart';
//
// class OrderHistoryScreen extends StatelessWidget {
//   const OrderHistoryScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text(
//         '📦 No past orders yet',
//         style: TextStyle(fontSize: 18),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cartitem.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = OrderLogs.orders; // use global orders

    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet'))
          : ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(
                  'Order #${index + 1} - ₹${order.totalAmount.toStringAsFixed(2)}'),
              subtitle: Text(
                  'Placed on: ${order.dateTime.toLocal().toString().substring(0, 19)}'),
              trailing: ElevatedButton(
                onPressed: () {
                  // Show order details
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Order Details'),
                      content: SizedBox(
                        width: double.maxFinite,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: order.items.length,
                          itemBuilder: (ctx, i) {
                            final item = order.items[i];
                            return ListTile(
                              leading: Icon(item.device.icon),
                              title: Text(item.device.name),
                              subtitle: Text(
                                  'Qty: ${item.quantity} - ₹${item.device.price * item.quantity}'),
                            );
                          },
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('View Details'),
              ),
            ),
          );
        },
      ),
    );
  }
}
