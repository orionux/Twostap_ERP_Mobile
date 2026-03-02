import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

// Data model for table rows
class AttendanceEntry {
  final String id;
  bool isExpanded;

  AttendanceEntry({required this.id, this.isExpanded = false});
}

class AttendanceTrackerScreen extends StatefulWidget {
  const AttendanceTrackerScreen({super.key});

  @override
  State<AttendanceTrackerScreen> createState() => _AttendanceTrackerScreenState();
}

class _AttendanceTrackerScreenState extends State<AttendanceTrackerScreen> {
  // State for managing expandable rows
  final List<AttendanceEntry> _attendanceData = [
    AttendanceEntry(id: '005', isExpanded: true),
    AttendanceEntry(id: '006'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Attendance Tracker',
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
          Expanded(child: _buildAttendanceTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Attendance List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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
              hintText: 'Search Name, ID',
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

  // MODIFICATION: This widget is rebuilt with the robust 2D scrolling pattern
  // to ensure correct alignment, no overflow, and the correct header style.
  Widget _buildAttendanceTable() {
    final Map<String, double> columnWidths = {
      'ID': 100, 'Name': 150, 'Shift In Date': 150, 'Shift In Time': 150, 
      'Shift Out Date': 150, 'Shift Out Time': 200, 'Working Hours': 200, 
      'Pay per Hour': 150, 'Additional': 150, 'Total Payment': 150
    };
    final double totalTableWidth = columnWidths.values.reduce((a, b) => a + b);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: totalTableWidth,
        child: Column(
          children: [
            _buildTableHeader(columnWidths),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: _attendanceData.map((entry) => _buildTableRow(entry, columnWidths)).toList(),
                ),
              ),
            ),
          ],
        ),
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
                Text(entry.key, style: headerStyle),
                const Spacer(),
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

  Widget _buildTableRow(AttendanceEntry entry, Map<String, double> columnWidths) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              entry.isExpanded = !entry.isExpanded;
            });
          },
          child: Container(
            height: 52,
            decoration: const BoxDecoration(
              color: AppColors.white,
              border: Border(bottom: BorderSide(color: AppColors.customGrey300)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: columnWidths['ID']! - 10, // Adjust for expand icon
                  child: Row(
                    children: [
                      Icon(
                        entry.isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right,
                        color: AppColors.customGrey800,
                      ),
                      const SizedBox(width: 10),
                      Text(entry.id),
                    ],
                  ),
                ),
                SizedBox(width: columnWidths['Name'], child: const Text('0')),
                SizedBox(width: columnWidths['Shift In Date'], child: const Text('0')),
                SizedBox(width: columnWidths['Shift In Time'], child: const Text('0')),
                SizedBox(width: columnWidths['Shift Out Date'], child: const Text('0')),
                SizedBox(width: columnWidths['Shift Out Time'], child: const Text('0')),
                SizedBox(width: columnWidths['Working Hours'], child: const Text('0')),
                SizedBox(width: columnWidths['Pay per Hour'], child: const Text('0')),
                SizedBox(width: columnWidths['Additional'], child: const Text('0')),
                SizedBox(width: columnWidths['Total Payment'], child: const Text('0')),
              ],
            ),
          ),
        ),
        if (entry.isExpanded) _buildExpandedActionRow(),
      ],
    );
  }

  Widget _buildExpandedActionRow() {
    return Container(
      color: AppColors.customGrey100,
      padding: const EdgeInsets.fromLTRB(56, 8, 16, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Action', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildActionIcon('assets/icons/eye.png', AppColors.customGreen),
                  const SizedBox(width: 8),
                  _buildActionIcon('assets/icons/edit.png', AppColors.customBlue),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(String iconPath, Color color) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Image.asset(iconPath, color: color, width: 20),
      ),
    );
  }
}