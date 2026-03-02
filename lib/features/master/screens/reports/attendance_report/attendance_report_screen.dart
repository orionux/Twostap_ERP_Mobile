import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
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
          Expanded(child: _buildAttendanceTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Attendance Report', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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
        // Improved breakpoints for better tablet support
        final bool isVeryLargeScreen = screenWidth > 1400;
        final bool isLargeScreen = screenWidth > 1100 && screenWidth <= 1400;
        final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1100;
        
        if (isVeryLargeScreen) {
          // Very large screens 
          return Row(
            children: [
              Expanded(flex: 3, child: _buildSearchField()),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDateRangeField()),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDropdownFilter('Shift')),
              const SizedBox(width: 12),
              Expanded(flex: 3, child: _buildDropdownFilter('Late Entries')),
              const Spacer(flex: 2),
              _buildRowsPerPageSelector(),
            ],
          );
        } else if (isLargeScreen) {
          // Large screens (tablets)
          return Column(
            children: [
              Row(
                children: [
                  Expanded(flex: 4, child: _buildSearchField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 4, child: _buildDateRangeField()),
                  const SizedBox(width: 12),
                  Expanded(flex: 3, child: _buildDropdownFilter('Shift')),
                  const Spacer(flex: 1),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(flex: 4, child: _buildDropdownFilter('Late Entries')),
                  const Spacer(flex: 7),
                ],
              ),
            ],
          );
        } else if (isMediumScreen) {
          // Medium screens - two rows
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
                  Expanded(flex: 5, child: _buildDropdownFilter('Shift')),
                  const SizedBox(width: 12),
                  Expanded(flex: 5, child: _buildDropdownFilter('Late Entries')),
                  const Spacer(flex: 1),
                ],
              ),
            ],
          );
        } else {
          // Small screens - three rows
          return Column(
            children: [
              Row(
                children: [
                  Expanded(flex: 7, child: _buildSearchField()),
                  const Spacer(flex: 1),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              _buildDateRangeField(),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildDropdownFilter('Shift')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDropdownFilter('Late Entries')),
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
        case 'Shift':
          return ['Morning Shift', 'Afternoon Shift', 'Night Shift', 'Split Shift', 'Weekend Shift'];
        case 'Late Entries':
          return ['All', 'Late Only', 'On Time Only', 'Absent'];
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
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'Emp. ID': screenWidth * 0.12,      
        'Emp. Name': screenWidth * 0.18, 
        'Date': screenWidth * 0.12,          
        'Shift': screenWidth * 0.14,        
        'Clock-in': screenWidth * 0.12,     
        'Clock-out': screenWidth * 0.12,    
        'Late': screenWidth * 0.10,        
        'Overtime': screenWidth * 0.10,      
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'Emp. ID': screenWidth * 0.13,       
        'Emp. Name': screenWidth * 0.17,    
        'Date': screenWidth * 0.12,        
        'Shift': screenWidth * 0.13,         
        'Clock-in': screenWidth * 0.12,     
        'Clock-out': screenWidth * 0.12,    
        'Late': screenWidth * 0.10,        
        'Overtime': screenWidth * 0.11,     
      };
    } else {
      // Small screens 
      return {
        'Emp. ID': screenWidth * 0.14,      
        'Emp. Name': screenWidth * 0.16,     
        'Date': screenWidth * 0.13,        
        'Shift': screenWidth * 0.12,        
        'Clock-in': screenWidth * 0.12,    
        'Clock-out': screenWidth * 0.12,    
        'Late': screenWidth * 0.10,          
        'Overtime': screenWidth * 0.11,     
      };
    }
  }

  Widget _buildAttendanceTable() {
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
    // Sample attendance data
    final List<Map<String, String>> sampleData = [
      {
        'Emp. ID': 'EMP001',
        'Emp. Name': 'Kasun Perera',
        'Date': '2024-01-15',
        'Shift': 'Morning Shift',
        'Clock-in': '08:00 AM',
        'Clock-out': '05:00 PM',
        'Late': 'No',
        'Overtime': '1.5 hrs',
      },
      {
        'Emp. ID': 'EMP002',
        'Emp. Name': 'Nimal Silva',
        'Date': '2024-01-15',
        'Shift': 'Afternoon Shift',
        'Clock-in': '02:15 PM',
        'Clock-out': '10:00 PM',
        'Late': 'Yes (15 min)',
        'Overtime': '0 hrs',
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
          Color? cellColor;
          
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 11,
                color: cellColor ?? Colors.black87,
                fontWeight: cellColor != null ? FontWeight.w600 : FontWeight.normal,
                fontStyle: cellData.toLowerCase() == 'absent' ? FontStyle.italic : FontStyle.normal,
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