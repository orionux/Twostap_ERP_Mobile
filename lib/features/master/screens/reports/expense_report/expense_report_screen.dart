import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class ExpenseReportScreen extends StatefulWidget {
  const ExpenseReportScreen({super.key});

  @override
  State<ExpenseReportScreen> createState() => _ExpenseReportScreenState();
}

class _ExpenseReportScreenState extends State<ExpenseReportScreen> {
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
          Expanded(child: _buildExpenseTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Expense Report', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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
              ),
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
          // Large screens - single row with all filters
          return Row(
            children: [
              Expanded(flex: 3, child: _buildSearchField()),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDateRangeField()),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDropdownFilter('Expense Type')),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDropdownFilter('Added By')),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDropdownFilter('Branch')),
              const Spacer(flex: 2),
              _buildRowsPerPageSelector(),
            ],
          );
        } else if (isMediumScreen) {
          // Medium screens - two rows
          return Column(
            children: [
              Row(
                children: [
                  Expanded(flex: 4, child: _buildSearchField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 4, child: _buildDateRangeField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 4, child: _buildDropdownFilter('Expense Type')),
                  const Spacer(flex: 2),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(flex: 4, child: _buildDropdownFilter('Added By')),
                  const SizedBox(width: 12),
                  Expanded(flex: 4, child: _buildDropdownFilter('Branch')),
                  const Spacer(flex: 6),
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
                  Expanded(flex: 6, child: _buildSearchField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 6, child: _buildDateRangeField()),
                  const Spacer(flex: 1),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildDropdownFilter('Expense Type')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDropdownFilter('Added By')),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildDropdownFilter('Branch')),
                  const Spacer(flex: 1),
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
        case 'Expense Type':
          return ['Maintenance', 'Office Supplies', 'Utilities', 'Marketing', 'Travel', 'Equipment', 'Food & Beverage', 'Other'];
        case 'Added By':
          return ['Admin', 'Manager', 'Accountant', 'Operations', 'Marketing Head'];
        case 'Branch':
          return ['Colombo', 'Kandy', 'Galle', 'Negombo', 'Jaffna'];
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
  Map<String, double> _getColumnWidths(double screenWidth) {
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'Expense ID': screenWidth * 0.12,        
        'Date': screenWidth * 0.11,            
        'Entered By': screenWidth * 0.12,      
        'Expense Category': screenWidth * 0.15, 
        'Remark': screenWidth * 0.25,           
        'Amount': screenWidth * 0.12,           
        'Branch': screenWidth * 0.08,          
        'Linked Report': screenWidth * 0.05,  
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'Expense ID': screenWidth * 0.13,        
        'Date': screenWidth * 0.12,              
        'Entered By': screenWidth * 0.12,        
        'Expense Category': screenWidth * 0.14,  
        'Remark': screenWidth * 0.22,          
        'Amount': screenWidth * 0.12,           
        'Branch': screenWidth * 0.10,          
        'Linked Report': screenWidth * 0.05,   
      };
    } else {
      // Small screens 
      return {
        'Expense ID': screenWidth * 0.14,        
        'Date': screenWidth * 0.13,             
        'Entered By': screenWidth * 0.12,      
        'Expense Category': screenWidth * 0.13,  
        'Remark': screenWidth * 0.20,          
        'Amount': screenWidth * 0.13,       
        'Branch': screenWidth * 0.10,       
        'Linked Report': screenWidth * 0.05,     
      };
    }
  }

  Widget _buildExpenseTable() {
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
      fontSize: 12,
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
    // Sample expense data
    final List<Map<String, String>> sampleData = [
      {
        'Expense ID': 'EXP-001',
        'Date': '2024-01-15',
        'Entered By': 'Admin',
        'Expense Category': 'Maintenance',
        'Remark': 'Aircon service and repair',
        'Amount': 'Rs. 3,500.00',
        'Branch': 'Colombo',
        'Linked Report': 'DR#001',
      },
      {
        'Expense ID': 'EXP-002',
        'Date': '2024-01-16',
        'Entered By': 'Manager',
        'Expense Category': 'Office Supplies',
        'Remark': 'Printer paper and stationery items',
        'Amount': 'Rs. 1,200.00',
        'Branch': 'Kandy',
        'Linked Report': 'DR#002',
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
          Color? branchColor;
          
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 11,
                color: categoryColor ?? amountColor ?? branchColor ?? Colors.black87,
                fontWeight: (categoryColor != null || amountColor != null || branchColor != null) 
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