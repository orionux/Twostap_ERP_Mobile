import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class ExpenseManagementScreen extends StatefulWidget {
  const ExpenseManagementScreen({super.key});

  @override
  State<ExpenseManagementScreen> createState() => _ExpenseManagementScreenState();
}

class _ExpenseManagementScreenState extends State<ExpenseManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Expense Management',
              iconAssetPath: 'assets/icons/finance.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            const MasterBottomNavBar(activeItem: 'Finance'),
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
          Expanded(child: _buildExpensesTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Expense List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, '/add-expense');
          },
          icon: const Icon(Icons.add, size: 16),
          label: const Text('Add Expenses'),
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final bool isLargeScreen = screenWidth > 1200;
        final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
        
        // Responsive flex values for filter bar
        final int searchFlex = isLargeScreen ? 3 : (isMediumScreen ? 3 : 2);
        final int dateFlex = isLargeScreen ? 3 : (isMediumScreen ? 3 : 2);
        final int categoryFlex = isLargeScreen ? 4 : (isMediumScreen ? 4 : 3);
        final int spacerFlex = isLargeScreen ? 4 : (isMediumScreen ? 3 : 2);

        return Row(
          children: [
            Expanded(
              flex: searchFlex,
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
              flex: dateFlex,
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
              flex: categoryFlex,
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  hintText: 'Expense Category',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                items: [
                  'Maintenance',
                  'Office Supplies',
                  'Utilities',
                  'Marketing',
                  'Travel',
                  'Food & Beverage',
                  'Equipment',
                  'Other'
                ].map((String value) {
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
              ),
            ),
            Spacer(flex: spacerFlex),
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
      },
    );
  }

  /// Get responsive column widths based on screen size
  Map<String, double> _getColumnWidths(double screenWidth) {
    // Define percentage-based widths for different screen sizes
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'Date': screenWidth * 0.14,            
        'Amount': screenWidth * 0.12,          
        'Expense Category': screenWidth * 0.18,  
        'Entered By': screenWidth * 0.14,       
        'Remark': screenWidth * 0.24,           
        'Linked Report': screenWidth * 0.18,     
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'Date': screenWidth * 0.15,          
        'Amount': screenWidth * 0.13,         
        'Expense Category': screenWidth * 0.17,  
        'Entered By': screenWidth * 0.15,       
        'Remark': screenWidth * 0.22,           
        'Linked Report': screenWidth * 0.18,     
      };
    } else {
      // Small screens 
      return {
        'Date': screenWidth * 0.16,              
        'Amount': screenWidth * 0.14,           
        'Expense Category': screenWidth * 0.16, 
        'Entered By': screenWidth * 0.16,        
        'Remark': screenWidth * 0.20,           
        'Linked Report': screenWidth * 0.18,    
      };
    }
  }

  Widget _buildExpensesTable() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Get available width from constraints
        final double availableWidth = constraints.maxWidth;
        final Map<String, double> columnWidths = _getColumnWidths(availableWidth);
        
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: availableWidth,
            ),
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
      fontSize: 13,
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
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
                const SizedBox(width: 4),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_drop_up, size: 12, color: AppColors.white),
                    Icon(Icons.arrow_drop_down, size: 12, color: AppColors.white),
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
    // Sample data - replace with actual data
    final List<Map<String, String>> sampleData = [
      {
        'Date': '2024-01-15',
        'Amount': 'Rs. 3,500.00',
        'Expense Category': 'Maintenance',
        'Entered By': 'Admin',
        'Remark': 'Aircon service and repair',
        'Linked Report': 'DR#0725-01',
      },
      {
        'Date': '2024-01-16',
        'Amount': 'Rs. 1,200.00',
        'Expense Category': 'Office Supplies',
        'Entered By': 'Manager',
        'Remark': 'Printer paper and stationery',
        'Linked Report': 'DR#0725-02',
      },
    ];

    final rowData = sampleData[index % sampleData.length];
    
    return Container(
      height: 52,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.customGrey300)),
        color: index % 2 == 0 ? Colors.transparent : AppColors.customGrey100.withOpacity(0.3),
      ),
      child: Row(
        children: columnWidths.entries.map((entry) {
          final cellData = rowData[entry.key] ?? '';
          Color? categoryColor;
          Color? amountColor;
          
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 12,
                color: categoryColor ?? amountColor ?? Colors.black87,
                fontWeight: (categoryColor != null || amountColor != null) 
                    ? FontWeight.w600 
                    : FontWeight.normal,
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