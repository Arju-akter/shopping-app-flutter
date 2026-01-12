import 'dart:convert';
import 'package:ecomapp/core/shared_preference_keys.dart';
import 'package:ecomapp/models/product_model.dart';
import 'package:ecomapp/models/product_quantity_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProvider with ChangeNotifier {
  List<ProductQuantityModel> _items = [];
  double totalPrice = 0;
  int totalItemsCount = 0;
  late SharedPreferences _sp;

  List<ProductQuantityModel> get items {
    return _items;
  }

  CartProvider() {
    _loadCart();
  }

  void addProduct(ProductModel product) {
    for (var item in _items) {
      if (item.product.id == product.id) {
        item.quantity = item.quantity + 1;
        notifyListeners();
        _calculateTotalPriceAndItems();
        _saveCart();
        return;
      }
    }
    _items.add(ProductQuantityModel(product: product, quantity: 1));
    notifyListeners();
    _calculateTotalPriceAndItems();
    _saveCart();
  }

  void removeProduct(ProductModel product) {
    for (var item in _items) {
      if (item.product.id == product.id) {
        item.quantity -= 1;
        if (item.quantity == 0) {
          _items.remove(item);
        }
        notifyListeners();
        _calculateTotalPriceAndItems();
        _saveCart();
      }
    }
    notifyListeners();
    _calculateTotalPriceAndItems();
    _saveCart();
  }

  void _calculateTotalPriceAndItems() {
    totalPrice = 0;
    totalItemsCount = 0;
    for (var item in _items) {
      totalPrice += (item.product.price ?? 0) * item.quantity;
      totalItemsCount += item.quantity;
    }
    notifyListeners();
  }

  int countProduct(ProductModel product) {
    for (var item in _items) {
      if (item.product.id == product.id) {
        return item.quantity;
      }
    }
    return 0;
  }

  bool payNow(String cardNumber) {
    try {
      // Get response from the fake payment client
      Map<String, dynamic> response =
          jsonDecode(Fakepaymentclient.Pay(cardNumber));

      // Check if the payment was successful
      if (response["success"] == true) {
        _items = [];
        notifyListeners();
        return true;
      }
    } catch (e) {
      print("Error in payNow: $e");
    }
    return false;
  }

  Future<void> _saveCart() async {
    print("Sahiba");
    List<String> cartData = [];
    for (var item in items) {
      cartData.add(jsonEncode(item.toJson()));
    }
    _sp = await SharedPreferences.getInstance();
    _sp.setString(SharedPreferenceKeys.CART, cartData.toString());
    print(cartData.toString());
  }

  Future<void> _loadCart() async {
    print("SAHiba MANnan");
    _sp = await SharedPreferences.getInstance();
    List cartData = jsonDecode(_sp.getString(SharedPreferenceKeys.CART) ?? "");
    for (var item in cartData) {
      _items.add(ProductQuantityModel.fromJson(item));
    }
    notifyListeners();
  }
}

class Fakepaymentclient {
  static String Pay(String cardNumber) {
    if (cardNumber == "1111") {
      return '''
      {
        "success": true
      }
      ''';
    }
    return '''
      {
        "success": false
      }
      ''';
  }
}
