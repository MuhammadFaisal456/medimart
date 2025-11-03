
import 'device.dart';

class CartItem {
  final Device device;
  int quantity;

  CartItem({
    required this.device,
    this.quantity = 1,
  });
}