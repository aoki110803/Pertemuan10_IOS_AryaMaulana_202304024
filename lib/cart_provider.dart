import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProvider with ChangeNotifier {
  int _count = 0;

  int get count => _count;

  CartProvider() {
    loadCart();
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();

    _count = prefs.getInt('jumlah_keranjang') ?? 0;

    notifyListeners();
  }

  Future<void> addItem() async {
    _count++;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('jumlah_keranjang', _count);

    notifyListeners();
  }
}