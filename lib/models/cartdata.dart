// lib/models/cartdata.dart
// import 'cartitem.dart';
//
// class CartData {
//   static final List<CartItem> cartItems = [];
// }


// import 'package:medimart/models/device.dart';
//
// class CartItem {
//   final Device device;
//   int quantity;
//
//   CartItem({required this.device, this.quantity = 1});
// }
//
// class CartData {
//   static List<CartItem> cartItems = [];
// }

// import 'package:medimart/models/device.dart';
//
// // Each item in the cart
// class CartItem {
//   final Device device;
//   int quantity;
//
//   CartItem({required this.device, this.quantity = 1});
// }
//
// // Cart storage (static list for simplicity)
// class CartData {
//   static List<CartItem> cartItems = [];
// }
//


import 'package:medimart/models/device.dart';

// ✅ Each item in the cart
class CartItem {
  final Device device;
  int quantity;

  CartItem({required this.device, this.quantity = 1});
}

// ✅ Shared cart storage
class CartData {
  static List<CartItem> cartItems = [];
}
