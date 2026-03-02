import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class ShiftsScreen extends StatefulWidget {
  const ShiftsScreen({super.key});

  @override
  State<ShiftsScreen> createState() => _ShiftsScreenState();
}

class _ShiftsScreenState extends State<ShiftsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Shifts',
              iconAssetPath: 'assets/icons/staff.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            const MasterBottomNavBar(activeItem: 'Staff'),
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
          Expanded(child: _buildShiftsTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Shift List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, '/add-shift');
          },
          icon: const Icon(Icons.add, size: 16),
          label: const Text('Add Shift'),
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
              hintText: 'Category',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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

  Map<String, double> _getColumnWidths(double screenWidth) {
    // Define percentage-based widths for different screen sizes
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'ID': screenWidth * 0.08,              
        'Shift Name': screenWidth * 0.16,     
        'Shift Duration': screenWidth * 0.18,  
        'Break Duration': screenWidth * 0.18,
        'Branch/Station': screenWidth * 0.16,  
        'Description': screenWidth * 0.24,  
      };
    } else if (isMediumScreen) {
      // Medium screens
      return {
        'ID': screenWidth * 0.10,             
        'Shift Name': screenWidth * 0.16,     
        'Shift Duration': screenWidth * 0.17, 
        'Break Duration': screenWidth * 0.17, 
        'Branch/Station': screenWidth * 0.16,
        'Description': screenWidth * 0.24,     
      };
    } else {
      // Small screens
      return {
        'ID': screenWidth * 0.10,           
        'Shift Name': screenWidth * 0.16,   
        'Shift Duration': screenWidth * 0.17,  
        'Break Duration': screenWidth * 0.17,
        'Branch/Station': screenWidth * 0.16, 
        'Description': screenWidth * 0.24,     
      };
    }
  }

  Widget _buildShiftsTable() {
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
        'ID': 'SH001',
        'Shift Name': 'Morning Shift',
        'Shift Duration': '06:00 AM - 02:00 PM',
        'Break Duration': '30 min + 15 min',
        'Branch/Station': 'Front Desk',
        'Description': 'Early morning operations and check-outs',
      },
      {
        'ID': 'SH002',
        'Shift Name': 'Afternoon Shift',
        'Shift Duration': '02:00 PM - 10:00 PM',
        'Break Duration': '45 min + 15 min',
        'Branch/Station': 'Restaurant',
        'Description': 'Lunch service and evening preparation',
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
          Color? shiftColor;
          Color? stationColor;
          
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 12,
                color: shiftColor ?? stationColor ?? Colors.black87,
                fontWeight: (shiftColor != null || stationColor != null) 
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