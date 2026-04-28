import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:luqma/model/cart_model.dart';
import 'package:luqma/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProvider extends ChangeNotifier {
  List<CartModel> _items = [];
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  final double _serviceCharge = 0.1;

  List<CartModel> get items => _items;

  CartProvider() {
    _loadCartFromStorage();
  }

  //save to storage
  Future<void> _saveCartToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    String encodedData = jsonEncode(
      _items.map((item) => item.toJson()).toList(),
    );
    await prefs.setString('cart_data', encodedData);
  }

  //load from storage
  Future<void> _loadCartFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    String? saveCart = prefs.getString('cart_data');
    if (saveCart != null) {
      List<dynamic> decodedList = jsonDecode(saveCart);
      _items = decodedList.map((item) => CartModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  //add to cart
  void addToCart(ProductModel product, int quantity, String note) {
    final index = _items.indexWhere((e) => e.product.id == product.id);
    if (index != -1) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartModel(product: product, quantity: quantity, note: note));
    }
    _saveCartToStorage();
    notifyListeners();
  }

  //remove from cart
  void removeFromCart(CartModel item) {
    _items.remove(item);
    _saveCartToStorage();
    notifyListeners();
  }

  //update quantity
  void updateQuantity(CartModel item, int quantity) {
    if (quantity >= 1) {
      item.quantity = quantity;
      _saveCartToStorage();
      notifyListeners();
    }
  }

  //clear cart
  void clearCart() {
    _items.clear();
    _saveCartToStorage();
    notifyListeners();
  }

  // total price
  double get subtotal {
    return _items.fold(
      0,
      (sum, item) =>
          sum +
          double.parse((item.product.price * item.quantity).toStringAsFixed(2)),
    );
  }

  //service charge
  double get serviceCharge {
    return double.parse((subtotal * _serviceCharge).toStringAsFixed(2));
  }

  //delivery charge
  double get delivery {
    return double.parse((0.25).toStringAsFixed(2));
  }

  //total price
  double get totalPrice {
    return double.parse(
      (subtotal + serviceCharge + delivery).toStringAsFixed(2),
    );
  }

  //checkout
  Future<void> checkout() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    notifyListeners();
  }

  //remove from storage
  Future<void> removeFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart_data');
    notifyListeners();
  }
}
