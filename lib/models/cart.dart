import 'product.dart';

class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});

  double get subtotal => product.price * quantity;
}

class CartModel {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  int totalUnits() => _items.values.fold(0, (sum, i) => sum + i.quantity);

  double totalPrice() => _items.values.fold(0.0, (sum, i) => sum + i.subtotal);

  void add(Product product, {int quantity = 1}) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity += quantity;
    } else {
      _items[product.id] = CartItem(product: product, quantity: quantity);
    }
  }

  void removeOne(Product product) {
    final existing = _items[product.id];
    if (existing == null) return;
    if (existing.quantity > 1) {
      existing.quantity -= 1;
    } else {
      _items.remove(product.id);
    }
  }

  void delete(Product product) {
    _items.remove(product.id);
  }

  void clear() {
    _items.clear();
  }
}



