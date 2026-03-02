import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class SalesReportScreen extends StatefulWidget {
  const SalesReportScreen({super.key});

  @override
  State<SalesReportScreen> createState() => _SalesReportScreenState();
}

class _SalesReportScreenState extends State<SalesReportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Reports',
              iconAssetPath: 'assets/icons/report.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            const MasterBottomNavBar(activeItem: 'Report'),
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
          Expanded(child: _buildSalesTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Sales Report', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Row(
          children: [
            ElevatedButton(
              onPressed: (){}, 
              child: const Text('PDF'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customGrey800, 
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: (){}, 
              child: const Text('Excel'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customGrey800, 
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              )
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final bool isLargeScreen = screenWidth > 1200;
        final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
        
        if (isLargeScreen) {
          // Large screens 
          return Row(
            children: [
              Expanded(flex: 2, child: _buildSearchField()),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: _buildDateRangeField()),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: _buildDropdownFilter('Payment Method')),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: _buildDropdownFilter('Cashier')),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: _buildDropdownFilter('Tax Profile')),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: _buildDropdownFilter('Customer')),
              const Spacer(flex: 1),
              _buildRowsPerPageSelector(),
            ],
          );
        } else if (isMediumScreen) {
          // Medium screens - 
          return Column(
            children: [
              Row(
                children: [
                  Expanded(flex: 3, child: _buildSearchField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 3, child: _buildDateRangeField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 3, child: _buildDropdownFilter('Payment Method')),
                  const Spacer(flex: 1),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(flex: 3, child: _buildDropdownFilter('Cashier')),
                  const SizedBox(width: 12),
                  Expanded(flex: 3, child: _buildDropdownFilter('Tax Profile')),
                  const SizedBox(width: 12),
                  Expanded(flex: 3, child: _buildDropdownFilter('Customer')),
                  const Spacer(flex: 4),
                ],
              ),
            ],
          );
        } else {
          // Small screens 
          return Column(
            children: [
              Row(
                children: [
                  Expanded(flex: 5, child: _buildSearchField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 5, child: _buildDateRangeField()),
                  const Spacer(flex: 1),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildDropdownFilter('Payment Method')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDropdownFilter('Cashier')),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildDropdownFilter('Tax Profile')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDropdownFilter('Customer')),
                ],
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildSearchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildDateRangeField() {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Date Range',
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildRowsPerPageSelector() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Rows per page:', style: TextStyle(fontSize: 12)),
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
            style: const TextStyle(fontSize: 12),
            items: <String>['10', '25', '50'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (_) {},
          ),
        ),
      ],
    );
  }
  
  Widget _buildDropdownFilter(String hint) {
    List<String> getFilterOptions(String filterType) {
      switch (filterType) {
        case 'Payment Method':
          return ['Cash', 'Card', 'Online', 'Credit', 'Cheque'];
        case 'Cashier':
          return ['John Doe', 'Jane Smith', 'Mike Johnson', 'Sarah Wilson'];
        case 'Tax Profile':
          return ['Standard VAT', 'Zero VAT', 'Exempt', 'Service Tax'];
        case 'Customer':
          return ['Walk-in', 'Regular Customer', 'VIP Customer', 'Corporate'];
        default:
          return [];
      }
    }

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      style: const TextStyle(fontSize: 14),
      items: getFilterOptions(hint).map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14),
          ),
        );
      }).toList(),
      onChanged: (value) {},
    );
  }

  /// Get responsive column widths based on screen size
  Map<String, double> _getColumnWidths(double screenWidth) {
    final bool isLargeScreen = screenWidth > 1400;
    final bool isMediumScreen = screenWidth > 1000 && screenWidth <= 1400;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'No': screenWidth * 0.03,                      // 3%
        'Date': screenWidth * 0.06,                    // 6%
        'Time': screenWidth * 0.05,                    // 5%
        'Invoice No': screenWidth * 0.15,              // 6%
        'Invoice Type': screenWidth * 0.06,            // 6%
        'Cashier': screenWidth * 0.06,                 // 6%
        'Customer': screenWidth * 0.07,                // 7%
        'Shift ID': screenWidth * 0.04,                // 4%
        'Token No': screenWidth * 0.05,                // 5%
        'Waiter/Rider': screenWidth * 0.06,            // 6%
        'Gross Total': screenWidth * 0.06,             // 6%
        'Service/Delivery Charge': screenWidth * 0.08, // 8%
        'Discount': screenWidth * 0.05,                // 5%
        'Total': screenWidth * 0.06,                   // 6%
        'Cash': screenWidth * 0.05,                    // 5%
        'Card': screenWidth * 0.05,                    // 5%
        'Online': screenWidth * 0.05,                  // 5%
        'Credit': screenWidth * 0.05,                  // 5%
        'Credit Paid': screenWidth * 0.05,             // 5%
        'Cheque': screenWidth * 0.05,                  // 5%
        'card Ref': screenWidth * 0.06,                // 6%
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'No': screenWidth * 0.04,                      // 4%
        'Date': screenWidth * 0.06,                    // 6%
        'Time': screenWidth * 0.05,                    // 5%
        'Invoice No': screenWidth * 0.08,              // 6%
        'Invoice Type': screenWidth * 0.09,            // 6%
        'Cashier': screenWidth * 0.07,                 // 6%
        'Customer': screenWidth * 0.08,                // 7%
        'Shift ID': screenWidth * 0.05,                // 4%
        'Token No': screenWidth * 0.06,                // 5%
        'Waiter/Rider': screenWidth * 0.07,            // 6%
        'Gross Total': screenWidth * 0.07,             // 6%
        'Service/Delivery Charge': screenWidth * 0.16, // 7%
        'Discount': screenWidth * 0.07,                // 5%
        'Total': screenWidth * 0.07,                   // 6%
        'Cash': screenWidth * 0.05,                    // 5%
        'Card': screenWidth * 0.06,                    // 5%
        'Online': screenWidth * 0.06,                  // 5%
        'Credit': screenWidth * 0.07,                  // 5%
        'Credit Paid': screenWidth * 0.08,             // 5%
        'Cheque': screenWidth * 0.07,                  // 5%
        'card Ref': screenWidth * 0.07,                // 6%
      };
    } else {
      // Small screens 
      return {
        'No': screenWidth * 0.04,                      // 4%
        'Date': screenWidth * 0.07,                    // 7%
        'Time': screenWidth * 0.06,                    // 6%
        'Invoice No': screenWidth * 0.07,              // 7%
        'Invoice Type': screenWidth * 0.06,            // 6%
        'Cashier': screenWidth * 0.06,                 // 6%
        'Customer': screenWidth * 0.07,                // 7%
        'Shift ID': screenWidth * 0.04,                // 4%
        'Token No': screenWidth * 0.05,                // 5%
        'Waiter/Rider': screenWidth * 0.06,            // 6%
        'Gross Total': screenWidth * 0.06,             // 6%
        'Service/Delivery Charge': screenWidth * 0.06, // 6%
        'Discount': screenWidth * 0.05,                // 5%
        'Total': screenWidth * 0.06,                   // 6%
        'Cash': screenWidth * 0.05,                    // 5%
        'Card': screenWidth * 0.05,                    // 5%
        'Online': screenWidth * 0.05,                  // 5%
        'Credit': screenWidth * 0.05,                  // 5%
        'Credit Paid': screenWidth * 0.05,             // 5%
        'Cheque': screenWidth * 0.05,                  // 5%
        'card Ref': screenWidth * 0.06,                // 6%
      };
    }
  }

  Widget _buildSalesTable() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;
        final Map<String, double> columnWidths = _getColumnWidths(availableWidth);
        
        // Calculate total required width for horizontal scrolling
        final double totalRequiredWidth = columnWidths.values.reduce((a, b) => a + b);
        
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: totalRequiredWidth > availableWidth ? totalRequiredWidth : availableWidth,
            child: Column(
              children: [
                _buildTableHeader(columnWidths),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(
                        2, // Example rows
                        (index) => _buildTableRow(columnWidths, index),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTableHeader(Map<String, double> columnWidths) {
    const headerStyle = TextStyle(
      fontWeight: FontWeight.bold, 
      color: AppColors.white,
      fontSize: 11,
    );
    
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
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              border: isLast ? null : Border(
                right: BorderSide(color: AppColors.white.withOpacity(0.2))
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    entry.key, 
                    style: headerStyle,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_drop_up, size: 10, color: AppColors.white),
                    Icon(Icons.arrow_drop_down, size: 10, color: AppColors.white),
                  ],
                )
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTableRow(Map<String, double> columnWidths, int index) {
    // Sample sales data
    final List<Map<String, String>> sampleData = [
      {
        'No': '1',
        'Date': '2024-01-15',
        'Time': '14:30',
        'Invoice No': 'INV-001',
        'Invoice Type': 'Dine-in',
        'Cashier': 'John Doe',
        'Customer': 'Walk-in',
        'Shift ID': 'S001',
        'Token No': 'T123',
        'Waiter/Rider': 'Server A',
        'Gross Total': '125.50',
        'Service/Delivery Charge': '12.50',
        'Discount': '5.00',
        'Total': '133.00',
        'Cash': '133.00',
        'Card': '0.00',
        'Online': '0.00',
        'Credit': '0.00',
        'Credit Paid': '0.00',
        'Cheque': '0.00',
        'card Ref': 'N/A',
      },
      {
        'No': '2',
        'Date': '2024-01-15',
        'Time': '15:45',
        'Invoice No': 'INV-002',
        'Invoice Type': 'Takeaway',
        'Cashier': 'Jane Smith',
        'Customer': 'Regular',
        'Shift ID': 'S001',
        'Token No': 'T124',
        'Waiter/Rider': 'Rider B',
        'Gross Total': '87.25',
        'Service/Delivery Charge': '8.00',
        'Discount': '0.00',
        'Total': '95.25',
        'Cash': '0.00',
        'Card': '95.25',
        'Online': '0.00',
        'Credit': '0.00',
        'Credit Paid': '0.00',
        'Cheque': '0.00',
        'card Ref': 'REF123',
      },
    ];

    final rowData = sampleData[index % sampleData.length];
    
    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.customGrey300)),
        color: index % 2 == 0 ? Colors.transparent : AppColors.customGrey100.withOpacity(0.3),
      ),
      child: Row(
        children: columnWidths.entries.map((entry) {
          final cellData = rowData[entry.key] ?? '0';
          Color? cellColor;
          
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 10,
                color: cellColor ?? Colors.black87,
                fontWeight: cellColor != null ? FontWeight.w600 : FontWeight.normal,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          );
        }).toList(),
      ),
    );
  }
}