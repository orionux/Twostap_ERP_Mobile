import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class ProductMasterScreen extends StatefulWidget {
  const ProductMasterScreen({super.key});

  @override
  State<ProductMasterScreen> createState() => _ProductMasterScreenState();
}

class _ProductMasterScreenState extends State<ProductMasterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Products',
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
          Expanded(child: _buildProductsTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Products List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, '/add-product');
          },
          icon: const Icon(Icons.add, size: 16),
          label: const Text('Add Products'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.customBrightBlue,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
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
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              hintText: 'Category',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            items: const [],
            onChanged: (value) {},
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

  Widget _buildProductsTable() {
    // Get screen width using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Calculate available width for the table 
    final availableWidth = screenWidth - 96; 
    final Map<String, double> columnWidths = {
      'ID': availableWidth * 0.10,                 
      'Name': availableWidth * 0.20,                  
      'Code': availableWidth * 0.10,           
      'Barcodes': availableWidth * 0.15,              
      'Price': availableWidth * 0.12,               
      'Reorder Level': availableWidth * 0.13,        
      'Category/Subcategory': availableWidth * 0.20,  
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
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
    final rowData = [
      'PRD005',
      'Premium Product Name',
      'PRD001',
      '9876543210123',
      '299.99',
      '25',
      'Electronics / Smartphones',
      'Tech Supplier Ltd'
    ];

    return Container(
      height: 52,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.customGrey300))
      ),
      child: Row(
        children: columnWidths.entries.toList().asMap().entries.map((entry) {
          final index = entry.key;
          final columnEntry = entry.value;
          final isLast = index == columnWidths.length - 1;
          
          return Container(
            width: columnEntry.value,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              border: isLast ? null : Border(right: BorderSide(color: AppColors.customGrey300.withOpacity(0.5))),
            ),
            child: Text(
              index < rowData.length ? rowData[index] : '0',
              style: const TextStyle(fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          );
        }).toList(),
      ),
    );
  }
}