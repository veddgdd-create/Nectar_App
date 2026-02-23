import 'package:nectar_ui/features/home/models/product_model.dart';

// Global cart manager - shared between all screens
class CartManager {
  static List<ProductModel> cartItems = [];

  static double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  static void addItem(ProductModel product) {
    // Check if item already exists
    final existingIndex = cartItems.indexWhere((item) => item.id == product.id);
    if (existingIndex >= 0) {
      // Increase quantity
      cartItems[existingIndex].quantity++;
    } else {
      // Add new item
      cartItems.add(product.copyWith(quantity: 1));
    }
  }

  static void removeItem(int index) {
    cartItems.removeAt(index);
  }

  static void clearCart() {
    cartItems.clear();
  }
}
