import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class GrnListScreen extends StatefulWidget {
  const GrnListScreen({super.key});

  @override
  State<GrnListScreen> createState() => _GrnListScreenState();
}

class _GrnListScreenState extends State<GrnListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Inventory Management - GRN',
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
          Expanded(child: _buildGrnTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('GRN List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Row(
          children: [
            ElevatedButton(
              onPressed: (){}, 
              child: const Text('PDF'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.grey, 
                foregroundColor: AppColors.white, 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: (){}, 
              child: const Text('Excel'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.grey, 
                foregroundColor: AppColors.white, 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/create-grn');
              },
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Create New GRN'),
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

  /// Get responsive column widths based on screen size
  Map<String, double> _getColumnWidths(double screenWidth) {
    // Define percentage-based widths for different screen sizes
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'GRN No.': screenWidth * 0.10,      
        'Date': screenWidth * 0.12,            
        'Supplier': screenWidth * 0.15,     
        'Invoice No.': screenWidth * 0.12,    
        'Received By': screenWidth * 0.12,  
        'Total Amount': screenWidth * 0.13,    
        'Status': screenWidth * 0.10,     
        'Final Amount': screenWidth * 0.13,   
        '': screenWidth * 0.03,             
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'GRN No.': screenWidth * 0.11,
        'Date': screenWidth * 0.12,        
        'Supplier': screenWidth * 0.14,     
        'Invoice No.': screenWidth * 0.12,  
        'Received By': screenWidth * 0.12,   
        'Total Amount': screenWidth * 0.12,    
        'Status': screenWidth * 0.11,      
        'Final Amount': screenWidth * 0.12,   
        '': screenWidth * 0.04,             
      };
    } else {
      // Small screens 
      return {
        'GRN No.': screenWidth * 0.12,       
        'Date': screenWidth * 0.12,       
        'Supplier': screenWidth * 0.13,     
        'Invoice No.': screenWidth * 0.12, 
        'Received By': screenWidth * 0.12,   
        'Total Amount': screenWidth * 0.12, 
        'Status': screenWidth * 0.11,     
        'Final Amount': screenWidth * 0.12, 
        '': screenWidth * 0.04,                
      };
    }
  }

  Widget _buildGrnTable() {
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
                        5, // Example rows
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
          final isActionColumn = entry.key == '';
          
          return Container(
            width: entry.value,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            alignment: isActionColumn ? Alignment.center : Alignment.centerLeft,
            decoration: BoxDecoration(
              border: isLast ? null : Border(
                right: BorderSide(color: AppColors.white.withOpacity(0.2))
              ),
            ),
            child: isActionColumn ? 
              const Icon(Icons.settings, size: 14, color: AppColors.white) :
              Row(
                children: [
                  Expanded(
                    child: Text(
                      entry.key, 
                      style: headerStyle,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  const SizedBox(width: 2),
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
        'GRN No.': 'GRN-240701',
        'Date': '01-Jul-2024',
        'Supplier': 'ABC Distributors',
        'Invoice No.': 'INV-1245',
        'Received By': 'Admin',
        'Total Amount': '\$12,500.00',
        'Status': 'Received',
        'Final Amount': '\$12,500.00',
      },
      {
        'GRN No.': 'GRN-240702',
        'Date': '02-Jul-2024',
        'Supplier': 'XYZ Suppliers',
        'Invoice No.': 'INV-1246',
        'Received By': 'Manager',
        'Total Amount': '\$8,750.00',
        'Status': 'Pending',
        'Final Amount': '\$8,750.00',
      },
      {
        'GRN No.': 'GRN-240703',
        'Date': '03-Jul-2024',
        'Supplier': 'Global Foods Ltd',
        'Invoice No.': 'INV-1247',
        'Received By': 'Supervisor',
        'Total Amount': '\$15,200.00',
        'Status': 'Received',
        'Final Amount': '\$15,200.00',
      },
      {
        'GRN No.': 'GRN-240704',
        'Date': '04-Jul-2024',
        'Supplier': 'Fresh Market Co',
        'Invoice No.': 'INV-1248',
        'Received By': 'Admin',
        'Total Amount': '\$6,890.00',
        'Status': 'In Transit',
        'Final Amount': '\$6,890.00',
      },
      {
        'GRN No.': 'GRN-240705',
        'Date': '05-Jul-2024',
        'Supplier': 'Premium Goods',
        'Invoice No.': 'INV-1249',
        'Received By': 'Manager',
        'Total Amount': '\$21,300.00',
        'Status': 'Received',
        'Final Amount': '\$21,300.00',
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
          final isActionColumn = entry.key == '';
          
          if (isActionColumn) {
            return Container(
              width: entry.value,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
              alignment: Alignment.center,
              child: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, size: 16),
                onSelected: (value) {
                  // Handle action selection
                  switch (value) {
                    case 'view':
                      // Handle view action
                      break;
                    case 'edit':
                      // Handle edit action
                      break;
                    case 'delete':
                      // Handle delete action
                      break;
                  }
                },
                itemBuilder: (BuildContext context) => [
                  const PopupMenuItem<String>(
                    value: 'view',
                    child: Text('View'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'edit',
                    child: Text('Edit'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'delete',
                    child: Text('Delete'),
                  ),
                ],
              ),
            );
          }
          
          final cellData = rowData[entry.key] ?? '';
          Color? statusColor;
          
          // Color coding for status
          // if (entry.key == 'Status') {
          //   switch (cellData.toLowerCase()) {
          //     case 'received':
          //       statusColor = Colors.green;
          //       break;
          //     case 'pending':
          //       statusColor = Colors.orange;
          //       break;
          //     case 'in transit':
          //       statusColor = Colors.blue;
          //       break;
          //     default:
          //       statusColor = Colors.grey;
          //   }
          // }
          
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 12,
                color: statusColor ?? Colors.black87,
                fontWeight: entry.key == 'Status' ? FontWeight.w600 : FontWeight.normal,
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