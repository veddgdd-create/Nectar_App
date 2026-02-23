import 'package:nectar_ui/features/home/models/product_model.dart';

// Global favorites manager - shared between all screens
class FavoritesManager {
  static List<ProductModel> favorites = [];

  static void toggleFavorite(ProductModel product) {
    final existingIndex = favorites.indexWhere((item) => item.id == product.id);
    if (existingIndex >= 0) {
      // Remove from favorites
      favorites.removeAt(existingIndex);
    } else {
      // Add to favorites
      favorites.add(product);
    }
  }

  static bool isFavorite(ProductModel product) {
    return favorites.any((item) => item.id == product.id);
  }

  static void clearFavorites() {
    favorites.clear();
  }
}
