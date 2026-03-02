import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';
import 'package:intl/intl.dart';

class AttendanceDetailsScreen extends StatefulWidget {
  const AttendanceDetailsScreen({super.key});

  @override
  State<AttendanceDetailsScreen> createState() => _AttendanceDetailsScreenState();
}

class _AttendanceDetailsScreenState extends State<AttendanceDetailsScreen> {
  String? _selectedEmployeeId;
  String? _selectedShift;

  final List<String> _employeeIds = ['E-001', 'E-002', 'E-003'];
  final List<String> _shifts = ['Morning Shift', 'Evening Shift', 'Night Shift'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey800,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildFormHeader(),
                          const SizedBox(height: 32),
                          _buildForm(),
                          const SizedBox(height: 24),
                          _buildTimeInfoPanel(),
                          const SizedBox(height: 32),
                          _buildActionButtons(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 1200;
    final isMediumScreen = screenWidth < 1600;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          // Logo section - 20% of screen width
          SizedBox(
            width: screenWidth * 0.2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.customGrey800,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.home, color: AppColors.customOrange, size: 20),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    'Cashier',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 18 : (isMediumScreen ? 20 : 24),
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: AppColors.customGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 14),
                ),
              ],
            ),
          ),
          
          // Action buttons section - 60% of screen width
          Expanded(
            child: isSmallScreen 
              ? _buildCompactActionButtonsRow() 
              : _buildActionButtonsRow(screenWidth, isMediumScreen),
          ),
          
          // User info section 
          SizedBox(
            width: screenWidth * 0.2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: isSmallScreen ? 28 : (isMediumScreen ? 32 : 36),
                  height: isSmallScreen ? 28 : (isMediumScreen ? 32 : 36),
                  // decoration: BoxDecoration(
                  //   color: AppColors.customGrey100,
                  //   borderRadius: BorderRadius.circular(8),
                  //   border: Border.all(color: AppColors.customGrey300, width: 1),
                  // ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.notifications,
                          color: AppColors.black,
                          size: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
                        ),
                      ),
                      // Notification badge
                      Positioned(
                        top: isSmallScreen ? 5 : (isMediumScreen ? 6 : 7),
                        right: isSmallScreen ? 5 : (isMediumScreen ? 6 : 7),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Jonh Wick',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: isSmallScreen ? 11 : (isMediumScreen ? 12 : 14),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Cashier',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 9 : (isMediumScreen ? 10 : 12),
                          color: AppColors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtonsRow(double screenWidth, bool isMediumScreen) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: _buildResponsiveActionButton('Attendance', Icons.person, AppColors.customIndigoBlue, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Revenue', Icons.attach_money, AppColors.customBlue, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Expenses', Icons.money_off, AppColors.customOrange, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Invoice History', Icons.history, AppColors.customViolet, isMediumScreen)),
        // Flexible(child: _buildResponsiveActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Tables', Icons.table_restaurant, AppColors.customBlue, isMediumScreen)),
      ],
    );
  }

  Widget _buildCompactActionButtonsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCompactActionButton('Attendance', Icons.person, AppColors.customIndigoBlue),
          _buildCompactActionButton('Revenue', Icons.attach_money, AppColors.customBlue),
          _buildCompactActionButton('Expenses', Icons.money_off, AppColors.customOrange),
          _buildCompactActionButton('Invoice History', Icons.history, AppColors.customViolet),
          // _buildCompactActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue),
          _buildCompactActionButton('Tables', Icons.table_restaurant, AppColors.customBlue),
        ],
      ),
    );
  }

  Widget _buildResponsiveActionButton(String label, IconData icon, Color color, bool isMediumScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: SizedBox(
        width: isMediumScreen ? 110 : 130, // Fixed width for all buttons
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(icon, size: isMediumScreen ? 14 : 16),
          label: Text(
            label,
            style: TextStyle(fontSize: isMediumScreen ? 10 : 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: AppColors.white,
            padding: EdgeInsets.symmetric(
              horizontal: isMediumScreen ? 8 : 12,
              vertical: isMediumScreen ? 8 : 12,
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
    );
  }

  Widget _buildCompactActionButton(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3.0),
      child: SizedBox(
        width: 105, // Increased width to accommodate longer text like "Invoice History"
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 12),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 9),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 16),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildFormHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Attendance', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        InkWell(
          onTap: () => Navigator.of(context).pop(),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.customGrey400),
            ),
            child: const Icon(Icons.close, size: 20, color: AppColors.customGrey800),
          ),
        ),
      ],
    );
  }

  Widget _buildForm() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 800;
    
    if (isSmallScreen) {
      return Column(
        children: [
          _buildTextField('Employee Name'),
          const SizedBox(height: 16),
          _buildDropdownField('Employee ID', _employeeIds, _selectedEmployeeId, (val) => setState(() => _selectedEmployeeId = val)),
          const SizedBox(height: 16),
          _buildDropdownField('Select Shift', _shifts, _selectedShift, (val) => setState(() => _selectedShift = val)),
        ],
      );
    }
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildTextField('Employee Name')),
        const SizedBox(width: 24),
        Expanded(child: _buildDropdownField('Employee ID', _employeeIds, _selectedEmployeeId, (val) => setState(() => _selectedEmployeeId = val))),
        const SizedBox(width: 24),
        Expanded(child: _buildDropdownField('Select Shift', _shifts, _selectedShift, (val) => setState(() => _selectedShift = val))),
      ],
    );
  }

  Widget _buildTextField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.customGrey100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, List<String> items, String? value, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.customGrey100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeInfoPanel() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 800;
    
    if (isSmallScreen) {
      return _buildVerticalTimeInfoPanel();
    }
    
    return Column(
      children: [
        Container(
          decoration: const BoxDecoration(
            color: AppColors.customGrey800,
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Row(
            children: [
              _buildTitleCell('Shift In Date'),
              _buildTitleCell('Shift In Time'),
              _buildTitleCell('Shift Out Date'),
              _buildTitleCell('Shift Out Time', showDivider: false),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.customGrey100,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
            border: Border.all(color: AppColors.customGrey300)
          ),
          child: Row(
            children: [
              _buildValueCell('Today ${DateFormat('dd-MMM-yyyy').format(DateTime.now())}', showIcon: true),
              _buildValueCell(DateFormat('hh:mm a').format(DateTime.now())),
              _buildValueCell('Today ${DateFormat('dd-MMM-yyyy').format(DateTime.now())}', showIcon: true),
              _buildValueCell('----', showDivider: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalTimeInfoPanel() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.customGrey100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.customGrey300),
      ),
      child: Column(
        children: [
          _buildVerticalTimeRow('Shift In Date', 'Today ${DateFormat('dd-MMM-yyyy').format(DateTime.now())}', showIcon: true),
          _buildDivider(),
          _buildVerticalTimeRow('Shift In Time', DateFormat('hh:mm a').format(DateTime.now())),
          _buildDivider(),
          _buildVerticalTimeRow('Shift Out Date', 'Today ${DateFormat('dd-MMM-yyyy').format(DateTime.now())}', showIcon: true),
          _buildDivider(),
          _buildVerticalTimeRow('Shift Out Time', '----'),
        ],
      ),
    );
  }

  Widget _buildVerticalTimeRow(String title, String value, {bool showIcon = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.customGrey800,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.customGrey800,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (showIcon) ...[
                const SizedBox(width: 8),
                Image.asset('assets/icons/calendar.png', color: AppColors.customGreen, width: 20),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      color: Colors.grey.withOpacity(0.3),
    );
  }

  Widget _buildTitleCell(String title, {bool showDivider = true}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: showDivider
              ? Border(right: BorderSide(color: Colors.white.withOpacity(0.2)))
              : null,
        ),
        child: Text(title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildValueCell(String value, {bool showIcon = false, bool showDivider = true}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: showDivider
              ? Border(right: BorderSide(color: Colors.grey.withOpacity(0.3)))
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                value,
                style: const TextStyle(color: AppColors.customGrey800, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (showIcon) ...[
              const SizedBox(width: 8),
              Image.asset('assets/icons/calendar.png', color: AppColors.customGreen, width: 20),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    
    if (isSmallScreen) {
      return Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Image.asset('assets/icons/checkMark.png', color: AppColors.white, width: 18),
              label: const Text('Save'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customBrightBlue,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: Image.asset('assets/icons/cancel.png', color: AppColors.white, width: 18),
              label: const Text('Cancel'),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.customOrange,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      );
    }
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: Image.asset('assets/icons/cancel.png', color: AppColors.white, width: 18),
          label: const Text('Cancel'),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.customOrange,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Image.asset('assets/icons/checkMark.png', color: AppColors.white, width: 18),
          label: const Text('Save'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.customBrightBlue,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}