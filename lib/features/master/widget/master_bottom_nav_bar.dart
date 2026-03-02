import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class MasterBottomNavBar extends StatelessWidget {
  final String activeItem;

  const MasterBottomNavBar({
    super.key,
    required this.activeItem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.customGrey900,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavBarItem(context, 'assets/icons/dashboard.png', 'Dashboard'),
          _buildNavBarItem(context, 'assets/icons/pos.png', 'POS'),
          _buildItemsPopupMenuNavItem(context),
          _buildBusinessPopupMenuNavItem(context),
          _buildStaffPopupMenuNavItem(context),
          _buildFinancePopupMenuNavItem(context),
          _buildReportPopupMenuNavItem(context),
          _buildSettingsPopupMenuNavItem(context),
        ],
      ),
    );
  }

  Widget _buildNavBarItem(BuildContext context, String iconPath, String label) {
    final bool isActive = activeItem == label;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.customGrey800 : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(iconPath, width: 24, height: 24, color: AppColors.white),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsPopupMenuNavItem(BuildContext context) {
    final bool isGroupActive = ['Items & Services', 'Items', 'Product', 'Packages', 'Categories', 'Inventory'].contains(activeItem);
    return Expanded(
      child: PopupMenuButton<String>(
        color: AppColors.customGrey800,
        offset: const Offset(0, -220),
        onSelected: (value) {
          switch (value) {
            case 'Items':
              Navigator.pushNamed(context, '/item-master');
              break;
            case 'Product':
              Navigator.pushNamed(context, '/product-master');
              break;
            case 'Packages':
              Navigator.pushNamed(context, '/package-master');
              break;
            case 'Categories':
              Navigator.pushNamed(context, '/category-master');
              break;
            case 'Inventory':
              Navigator.pushNamed(context, '/grn-list');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Items', child: Text('Items', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Product', child: Text('Product', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Packages', child: Text('Packages', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Categories', child: Text('Categories', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Inventory', child: Text('Inventory', style: TextStyle(color: AppColors.white))),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isGroupActive ? AppColors.customGrey800 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/services.png', width: 24, height: 24, color: AppColors.white),
              const SizedBox(height: 4),
              const Text(
                'Items & Services',
                style: TextStyle(fontSize: 10, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildBusinessPopupMenuNavItem(BuildContext context) {
    final bool isGroupActive = ['Business', 'Customers', 'Suppliers', 'Agents'].contains(activeItem);
    return Expanded(
      child: PopupMenuButton<String>(
        color: AppColors.customGrey800,
        offset: const Offset(0, -150),
        onSelected: (value) {
          switch (value) {
            case 'Customers':
              Navigator.pushNamed(context, '/customer-management');
              break;
            case 'Suppliers':
              Navigator.pushNamed(context, '/suppliers-master');
              break;
            case 'Agents':
              Navigator.pushNamed(context, '/agents');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Customers', child: Text('Customers', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Suppliers', child: Text('Suppliers', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Agents', child: Text('Agents', style: TextStyle(color: AppColors.white))),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isGroupActive ? AppColors.customGrey800 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/businessContacts.png', width: 24, height: 24, color: AppColors.white),
              const SizedBox(height: 4),
              const Text(
                'Business',
                style: TextStyle(fontSize: 10, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStaffPopupMenuNavItem(BuildContext context) {
    final bool isGroupActive = ['Staff', 'Employees'].contains(activeItem);
    return Expanded(
      child: PopupMenuButton<String>(
        color: AppColors.customGrey800,
        offset: const Offset(0, -250),
        onSelected: (value) {
          switch (value) {
            case 'Employees':
              Navigator.pushNamed(context, '/employees-management');
              break;
            case 'Employee Types':
              Navigator.pushNamed(context, '/employee-types');
              break;
            case 'Shifts':
              Navigator.pushNamed(context, '/shifts');
              break;
            case 'Leave':
              Navigator.pushNamed(context, '/leave');
              break;
            case 'Attendance':
              Navigator.pushNamed(context, '/attendance');
              break;
            case 'Roles & Permissions':
              Navigator.pushNamed(context, '/roles');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Employees', child: Text('Employees', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Employee Types', child: Text('Employee Types', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Shifts', child: Text('Shifts', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Leave', child: Text('Leave', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Attendance', child: Text('Attendance', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Roles & Permissions', child: Text('Roles & Permissions', style: TextStyle(color: AppColors.white))),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isGroupActive ? AppColors.customGrey800 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/staff.png', width: 24, height: 24, color: AppColors.white),
              const SizedBox(height: 4),
              const Text(
                'Staff',
                style: TextStyle(fontSize: 10, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildFinancePopupMenuNavItem(BuildContext context) {
    final bool isGroupActive = ['Finance', 'Payroll', 'Expense'].contains(activeItem);
    return Expanded(
      child: PopupMenuButton<String>(
        color: AppColors.customGrey800,
        offset: const Offset(0, -180),
        onSelected: (value) {
          switch (value) {
            case 'Sales':
              Navigator.pushNamed(context, '/sales');
              break;
            case 'Expense':
              Navigator.pushNamed(context, '/expense');
              break;
            case 'Payroll':
              Navigator.pushNamed(context, '/payroll-management');
              break;
            case 'Tax & Currency':
              Navigator.pushNamed(context, '/tax-currency');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Sales', child: Text('Sales', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Expense', child: Text('Expense', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Payroll', child: Text('Payroll', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Tax & Currency', child: Text('Tax & Currency', style: TextStyle(color: AppColors.white))),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isGroupActive ? AppColors.customGrey800 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/finance.png', width: 24, height: 24, color: AppColors.white),
              const SizedBox(height: 4),
              const Text(
                'Finance',
                style: TextStyle(fontSize: 10, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Report popup menu
  Widget _buildReportPopupMenuNavItem(BuildContext context) {
    final bool isGroupActive = ['Report', 'Sales Report'].contains(activeItem);
    return Expanded(
      child: PopupMenuButton<String>(
        color: AppColors.customGrey800,
        offset: const Offset(0, -220),
        onSelected: (value) {
          switch (value) {
            case 'Sales Report':
              Navigator.pushNamed(context, '/sales-report');
              break;
            case 'Expense Report':
              Navigator.pushNamed(context, '/expense-report');
              break;
            case 'Payroll Report':
              Navigator.pushNamed(context, '/payroll-report');
              break;
            case 'Attendance Report':
              Navigator.pushNamed(context, '/attendance-report');
              break;
            case 'Customer Summary Report':
              Navigator.pushNamed(context, '/customer-summary-report');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Sales Report', child: Text('Sales Report', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Expense Report', child: Text('Expense Report', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Payroll Report', child: Text('Payroll Report', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Attendance Report', child: Text('Attendance Report', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Customer Summary Report', child: Text('Customer Summary Report', style: TextStyle(color: AppColors.white))),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isGroupActive ? AppColors.customGrey800 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/report.png', width: 24, height: 24, color: AppColors.white),
              const SizedBox(height: 4),
              const Text(
                'Report',
                style: TextStyle(fontSize: 10, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildSettingsPopupMenuNavItem(BuildContext context) {
    final bool isGroupActive = ['Settings', 'Station & Branch'].contains(activeItem);
    return Expanded(
      child: PopupMenuButton<String>(
        color: AppColors.customGrey800,
        offset: const Offset(0, -150),
        onSelected: (value) {
          switch (value) {
            case 'Station & Branch':
              Navigator.pushNamed(context, '/branch-stations');
              break;
            case 'Table Layout':
              Navigator.pushNamed(context, '/table-layout');
              break;
            case 'System Preferences':
              Navigator.pushNamed(context, '/system-preferences');
              break;
          }
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          const PopupMenuItem<String>(value: 'Station & Branch', child: Text('Station & Branch', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'Table Layout', child: Text('Table Layout', style: TextStyle(color: AppColors.white))),
          const PopupMenuItem<String>(value: 'System Preferences', child: Text('System Preferences', style: TextStyle(color: AppColors.white))),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isGroupActive ? AppColors.customGrey800 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/settings.png', width: 24, height: 24, color: AppColors.white),
              const SizedBox(height: 4),
              const Text(
                'Settings',
                style: TextStyle(fontSize: 10, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}