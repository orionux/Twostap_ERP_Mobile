import 'package:flutter/foundation.dart';
import 'package:hotel_management_system/core/constants/api_constants.dart';
import 'package:hotel_management_system/core/network/api_service.dart';
import 'package:hotel_management_system/data/models/invoice.dart';

class InvoiceRepository {
  final ApiService _apiService;

  InvoiceRepository(this._apiService);

  Future<List<Invoice>> getInvoices() async {
    try {
      final response = await _apiService.get(ApiConstants.invoicesEndpoint);
      if (response.statusCode == 200) {
        return (response.data as List).map((i) => Invoice.fromJson(i)).toList();
      }
      throw Exception('Failed to load invoices: ${response.statusCode}');
    } catch (e) {
      debugPrint('Error in getInvoices: $e');
      rethrow;
    }
  }

  Future<Invoice> createInvoice(Invoice invoice) async {
    try {
      final response = await _apiService.post(
        ApiConstants.invoicesEndpoint,
        invoice.toJson(),
      );
      if (response.statusCode == 201) {
        return Invoice.fromJson(response.data);
      }
      throw Exception('Failed to create invoice: ${response.statusCode}');
    } catch (e) {
      debugPrint('Error in createInvoice: $e');
      rethrow;
    }
  }

  Future<List<int>> getOccupiedTables() async {
    try {
      final response = await _apiService.get(ApiConstants.tablesEndpoint);
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        if (data.containsKey('occupied')) {
          return (data['occupied'] as List).cast<int>();
        }
        throw Exception('Invalid response format: missing occupied tables data');
      }
      throw Exception('Failed to load tables: ${response.statusCode}');
    } catch (e) {
      debugPrint('Error in getOccupiedTables: $e');
      rethrow;
    }
  }
}