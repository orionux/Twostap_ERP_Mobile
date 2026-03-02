import 'package:flutter/material.dart';
import 'package:hotel_management_system/data/repositories/invoice_repository.dart';

class TableProvider with ChangeNotifier {
  final InvoiceRepository _repository;

  TableProvider(this._repository);

  List<int> _occupiedTables = [];
  List<int> get occupiedTables => _occupiedTables;

  int? _selectedTable;
  int? get selectedTable => _selectedTable;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> loadOccupiedTables() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _occupiedTables = await _repository.getOccupiedTables();
      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _occupiedTables = []; // Clear previous data on error
      debugPrint('Error loading occupied tables: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectTable(int tableNumber) {
    if (!_occupiedTables.contains(tableNumber)) {
      _selectedTable = tableNumber;
      notifyListeners();
    }
  }

  void clearSelection() {
    _selectedTable = null;
    notifyListeners();
  }

  void reset() {
    _occupiedTables = [];
    _selectedTable = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}