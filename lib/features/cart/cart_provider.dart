import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {

  List<Map<String, dynamic>> products = [];

  int get total {
    int sum = 0;
    for (var p in products) {
      sum += p["price"] as int;
    }
    return sum;
  }

  void addProduct(Map<String, dynamic> product) {
    products.add(product);
    notifyListeners();
  }

  void clearCart() {
    products.clear();
    notifyListeners();
  }
}