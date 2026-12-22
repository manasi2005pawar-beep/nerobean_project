import 'menu_item.dart';

class CartItem {
  final MenuItemModel menuItem;
  final MenuItemSize size;
  int quantity;

  CartItem({required this.menuItem, required this.size, this.quantity = 1});

  double get totalPrice => size.price * quantity;
}
