import 'package:flutter/material.dart';
import 'package:hotel_management_system/data/models/invoice.dart';

class CashierProvider with ChangeNotifier {
  String _selectedCategory = 'food';
  String get selectedCategory => _selectedCategory;

  String _selectedSubCategory = 'All';
  String get selectedSubCategory => _selectedSubCategory;

  String? _selectedWaiter;
  String? get selectedWaiter => _selectedWaiter;

  String? _selectedCustomer;
  String? get selectedCustomer => _selectedCustomer;

  List<InvoiceItem> _cartItems = [];
  List<InvoiceItem> get cartItems => List.unmodifiable(_cartItems);

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSubCategory(String subCategory) {
    _selectedSubCategory = subCategory;
    notifyListeners();
  }

  void setWaiter(String waiter) {
    _selectedWaiter = waiter;
    notifyListeners();
  }

  void setCustomer(String customer) {
    _selectedCustomer = customer;
    notifyListeners();
  }

  void addToCart(InvoiceItem item) {
    final existingIndex = _cartItems.indexWhere((i) => i.productId == item.productId);
    if (existingIndex >= 0) {
      // If item exists, just increment its quantity
      incrementQuantity(item.productId);
    } else {
      // Otherwise, add it to the cart
      _cartItems.add(item);
    }
    notifyListeners();
  }
  
  void incrementQuantity(String productId) {
    final existingIndex = _cartItems.indexWhere((i) => i.productId == productId);
    if (existingIndex >= 0) {
      _cartItems[existingIndex] = InvoiceItem(
        productId: _cartItems[existingIndex].productId,
        name: _cartItems[existingIndex].name,
        price: _cartItems[existingIndex].price,
        quantity: _cartItems[existingIndex].quantity + 1,
      );
      notifyListeners();
    }
  }
  
  void decrementQuantity(String productId) {
    final existingIndex = _cartItems.indexWhere((i) => i.productId == productId);
    if (existingIndex >= 0) {
      final currentQuantity = _cartItems[existingIndex].quantity;
      if (currentQuantity > 1) {
         _cartItems[existingIndex] = InvoiceItem(
          productId: _cartItems[existingIndex].productId,
          name: _cartItems[existingIndex].name,
          price: _cartItems[existingIndex].price,
          quantity: currentQuantity - 1,
        );
      } else {
        // If quantity is 1, remove the item
        removeFromCart(productId);
      }
      notifyListeners();
    }
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.productId == productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  double get subtotal {
    return _cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  // Assuming a standard 10% service charge for calculation
  double get serviceCharge {
    return subtotal * 0.10;
  }
  
  double get cartTotal {
    return subtotal + serviceCharge;
  }
}