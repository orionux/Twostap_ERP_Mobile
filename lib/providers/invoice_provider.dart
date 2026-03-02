import 'package:flutter/material.dart';
import 'package:hotel_management_system/data/models/invoice.dart';
import 'package:hotel_management_system/data/repositories/invoice_repository.dart';

class InvoiceProvider with ChangeNotifier {
  final InvoiceRepository _repository;

  InvoiceProvider(this._repository);

  Invoice? _currentInvoice;
  Invoice? get currentInvoice => _currentInvoice;

  String? _selectedInvoiceType;
  String? get selectedInvoiceType => _selectedInvoiceType;

  Future<void> createInvoice(Invoice invoice) async {
    try {
      _currentInvoice = await _repository.createInvoice(invoice);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  void setInvoiceType(String type) {
  _selectedInvoiceType = type.isNotEmpty ? type : null;
  notifyListeners();
  }

  void resetInvoice() {
    _currentInvoice = null;
    _selectedInvoiceType = null;
    notifyListeners();
  }
}