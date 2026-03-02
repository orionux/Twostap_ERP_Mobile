// lib/features/master/screens/item_master_screen.dart
import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart'; // Import the new header
import 'package:hotel_management_system/utils/appColors.dart';

class ItemMasterScreen extends StatefulWidget {
  const ItemMasterScreen({super.key});

  @override
  State<ItemMasterScreen> createState() => _ItemMasterScreenState();
}

class _ItemMasterScreenState extends State<ItemMasterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            MasterScreenHeader( // Use the new header widget
              title: 'Items',
              iconAssetPath: 'assets/icons/services.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            const MasterBottomNavBar(activeItem: 'Items & Services'),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // Remove the old _buildHeader() method since it's now replaced by MasterScreenHeader

  Widget _buildContentArea() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          _buildContentHeader(),
          const SizedBox(height: 24),
          _buildFilterBar(),
          const SizedBox(height: 24),
          Expanded(child: _buildItemsTable()),
        ],
      ),
    );
  }

  // ... rest of your existing methods remain the same
  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Item List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/import-items');
              },
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Import Items'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customGreen,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/add-item');
              },
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Add Item'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customBrightBlue,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: TextField(
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Date Range',
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
              ),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const Spacer(flex: 3),
        const Text('Rows per page:'),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.customGrey300),
          ),
          child: DropdownButton<String>(
            value: '10',
            underline: const SizedBox(),
            items: <String>['10', '25', '50'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (_) {},
          ),
        ),
      ],
    );
  }

  Widget _buildItemsTable() {
    // Get screen width using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Calculate available width for the table (subtract padding and margins)
    final availableWidth = screenWidth - 96; // 24 (outer padding) * 2 + 24 (container padding) * 2 = 96
    
    // Define responsive column widths based on percentage of available width
    // Total columns: 12, so we'll distribute the width proportionally
    final Map<String, double> columnWidths = {
      'ID': availableWidth * 0.08,                    // 8% - Short IDs
      'Name': availableWidth * 0.12,                  // 12% - Item names
      'Code': availableWidth * 0.18,                  // 8% - Short codes
      'Barcodes': availableWidth * 0.09,              // 9% - Barcode numbers
      'Unit': availableWidth * 0.06,                  // 6% - Short unit names
      'Price': availableWidth * 0.08,                 // 8% - Price values
      'Reorder Level': availableWidth * 0.10,         // 10% - Reorder quantities
      'Category/Subcategory': availableWidth * 0.15,  // 15% - Longer category names
      'Parent Item': availableWidth * 0.11,           // 11% - Parent item names
      'Pack/Carton Size': availableWidth * 0.12,      // 12% - Size information
      'Brand': availableWidth * 0.08,                 // 8% - Brand names
      'Supplier': availableWidth * 0.13               // 13% - Supplier names
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTableHeader(columnWidths),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(
                  3,
                  (index) => _buildTableRow(columnWidths),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(Map<String, double> columnWidths) {
    const headerStyle = TextStyle(fontWeight: FontWeight.bold, color: AppColors.white);
    
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: AppColors.customGrey800,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Row(
        children: columnWidths.entries.map((entry) {
          final isLast = entry.key == columnWidths.keys.last;
          return Container(
            width: entry.value,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              border: isLast ? null : Border(right: BorderSide(color: AppColors.white.withOpacity(0.2))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    entry.key, 
                    style: headerStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_drop_up, size: 14, color: AppColors.white),
                    Icon(Icons.arrow_drop_down, size: 14, color: AppColors.white),
                  ],
                )
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTableRow(Map<String, double> columnWidths) {
    return Container(
      height: 52,
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.customGrey300))),
      child: Row(
        children: [
          Container(width: columnWidths['ID'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('INV25012545')),
          Container(width: columnWidths['Name'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('Customer here')),
          Container(width: columnWidths['Code'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('Customer here')),
          Container(width: columnWidths['Barcodes'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Unit'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Price'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Reorder Level'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Category/Subcategory'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Parent Item'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Pack/Carton Size'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Brand'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
          Container(width: columnWidths['Supplier'], padding: const EdgeInsets.symmetric(horizontal: 16), alignment: Alignment.centerLeft, child: const Text('0')),
        ],
      ),
    );
  }
}