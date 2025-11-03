import 'cartitem.dart';

class Order {
  final List<CartItem> items;
  final double totalAmount;
  final DateTime dateTime;

  Order({
    required this.items,
    required this.totalAmount,
    required this.dateTime,
  });
}

// Global orders list
class OrderLogs {
  static List<Order> orders = [];
}
