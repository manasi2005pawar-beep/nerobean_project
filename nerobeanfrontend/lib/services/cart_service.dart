import '../models/cart_item.dart';
import '../models/menu_item.dart';

class CartService {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItems {
    return _items.fold(0, (total, item) => total + item.quantity);
  }

  double get totalAmount {
    return _items.fold(0, (total, item) => total + item.totalPrice);
  }

  void addItem({required MenuItemModel menuItem, required MenuItemSize size}) {
    final existingIndex = _items.indexWhere(
      (item) => item.menuItem.id == menuItem.id && item.size.id == size.id,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(menuItem: menuItem, size: size));
    }
  }

  void removeItem(CartItem cartItem) {
    final index = _items.indexOf(cartItem);

    if (index == -1) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
  }

  void removeAllOfItem(CartItem cartItem) {
    _items.remove(cartItem);
  }

  void clearCart() {
    _items.clear();
  }
}
