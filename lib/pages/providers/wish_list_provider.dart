import 'package:flutter/material.dart';
import 'package:ecomapp/models/product_model.dart';

class WishlistProvider with ChangeNotifier {
  final List<ProductModel> _items = [];

  List<ProductModel> get items => _items;

  bool isInWishlist(ProductModel product) {
    return _items.any((p) => p.id == product.id);
  }

  void toggleWishlist(ProductModel product) {
    if (isInWishlist(product)) {
      _items.removeWhere((p) => p.id == product.id);
    } else {
      _items.add(product);
    }
    notifyListeners();
  }
}
