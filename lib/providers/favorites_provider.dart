import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/favorites_service.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => _favoriteIds;

  bool isFavorite(Product product) {
    return _favoriteIds.contains(product.id);
  }

  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product)) {
      _favoriteIds.remove(product.id);
    } else {
      _favoriteIds.add(product.id);
    }
    await FavoritesService.saveFavorites(_favoriteIds);
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final saved = await FavoritesService.loadFavorites();
    _favoriteIds
      ..clear()
      ..addAll(saved);
    notifyListeners();
  }
}
