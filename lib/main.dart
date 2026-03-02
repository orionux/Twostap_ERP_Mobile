import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/auth/screens/login_screen.dart';
import 'package:hotel_management_system/features/master/screens/finance/expense/add_expense_screen.dart';
import 'package:hotel_management_system/features/master/screens/finance/expense/expense_management_screen.dart';
import 'package:hotel_management_system/features/master/screens/finance/payroll/payroll_management_screen.dart';
import 'package:hotel_management_system/features/master/screens/finance/payroll/salary_configuration_screen.dart';
import 'package:hotel_management_system/features/master/screens/business/customers/add_customer_form_screen.dart';
import 'package:hotel_management_system/features/customer/screens/add_customer_screen.dart';
import 'package:hotel_management_system/features/master/screens/business/customers/customer_management_screen.dart';
import 'package:hotel_management_system/features/financial/screens/add_expenses_screen.dart';
import 'package:hotel_management_system/features/cashier_pos/screens/add_food_items_options_screen.dart';
import 'package:hotel_management_system/features/cashier_pos/screens/add_food_items_screen.dart';
import 'package:hotel_management_system/features/financial/screens/add_revenue_screen.dart';
import 'package:hotel_management_system/features/attendance/screens/attendance_details_screen.dart';
import 'package:hotel_management_system/features/master/screens/business/suppliers/add_supplier_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/inventory/create_grn_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/inventory/grn_list_screen.dart';
import 'package:hotel_management_system/features/invoice/screens/invoice_history_screen.dart';
import 'package:hotel_management_system/features/kitchen/screens/kitchen_screen.dart';
import 'package:hotel_management_system/features/attendance/screens/mark_attendance_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/categories/add_category_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/categories/category_master_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/package/add_package_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/items/add_item_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/package/package_master_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/products/add_product_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/items/import_items_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/items/item_master_screen.dart';
import 'package:hotel_management_system/features/master/screens/items&Services/products/product_master_screen.dart';
import 'package:hotel_management_system/features/master/screens/business/suppliers/suppliers_master_screen.dart';
import 'package:hotel_management_system/features/payment/screens/payment_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/employees/add_employee_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/employees/employees_management_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/shifts/add_shift_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/employees_types/add_user_type_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/employees_types/employee_types_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/shifts/shifts_screen.dart';
import 'package:hotel_management_system/features/master/screens/staff/attendance/attendance_tracker_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/station_branch/add_branch_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/station_branch/add_station_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/station_branch/branch_stations_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/system_preferences/default_tax_profiles/default_tax_profiles_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/system_preferences/invoice_branding/invoice_branding_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/system_preferences/number_format_setup/number_format_setup_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/system_preferences/system_preferences_screen.dart';
import 'package:hotel_management_system/features/master/screens/reports/sales_report/sales_report_screen.dart';
import 'package:hotel_management_system/features/master/screens/reports/attendance_report/attendance_report_screen.dart';
import 'package:hotel_management_system/features/master/screens/reports/customer_summary_report/customer_summary_report_screen.dart';
import 'package:hotel_management_system/features/master/screens/reports/expense_report/expense_report_screen.dart';
import 'package:hotel_management_system/features/master/screens/reports/payroll_report/payroll_report_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/system_preferences/notification_template/edit_template_screen.dart';
import 'package:hotel_management_system/features/master/screens/settings/system_preferences/notification_template/template_list_screen.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import 'package:hotel_management_system/core/network/api_service.dart';
import 'package:hotel_management_system/data/repositories/invoice_repository.dart';
import 'package:hotel_management_system/providers/cashier_provider.dart';
import 'package:hotel_management_system/providers/invoice_provider.dart';
import 'package:hotel_management_system/providers/table_provider.dart';
import 'package:hotel_management_system/features/invoice/screens/add_invoice_screen.dart';
import 'package:hotel_management_system/features/cashier_pos/screens/cashier_start_screen.dart';
import 'package:hotel_management_system/features/invoice/screens/table_selection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = Dio();
    final apiService = ApiService(dio);
    final invoiceRepository = InvoiceRepository(apiService);

    return MultiProvider(
      providers: [
        Provider(create: (_) => apiService),
        Provider(create: (_) => invoiceRepository),
        ChangeNotifierProvider(create: (_) => CashierProvider()),
        ChangeNotifierProvider(
          create: (_) => InvoiceProvider(invoiceRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => TableProvider(invoiceRepository),
        ),
      ],
      child: MaterialApp(
        title: 'Hotel Management System',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/': (context) => const CashierStartScreen(),
          '/item-master': (context) => const ItemMasterScreen(),
          '/add-item': (context) => const AddItemScreen(),
          '/import-items': (context) => const ImportItemsScreen(),
          '/product-master': (context) => const ProductMasterScreen(),
          '/add-product': (context) => const AddProductScreen(),
          '/package-master': (context) => const PackageMasterScreen(),
          '/add-package': (context) => const AddPackageScreen(),
          '/category-master': (context) => const CategoryMasterScreen(),
          '/add-category': (context) => const AddCategoryScreen(),
          '/grn-list': (context) => const GrnListScreen(),
          '/create-grn': (context) => const CreateGrnScreen(),

          // placeholder routes for other business screens
          '/customer-management': (context) => const CustomerManagementScreen(),
          '/add-customer-form': (context) => const AddCustomerFormScreen(),
          '/suppliers-master': (context) => const SuppliersMasterScreen(),
          '/add-supplier': (context) => const AddSupplierScreen(),
          '/agents': (context) => const Scaffold(body: Center(child: Text("Agents Screen"))),
          
          // routes for Staff section
          '/employees-management': (context) => const EmployeesManagementScreen(),
          '/add-employee': (context) => const AddEmployeeScreen(),
          '/employee-types': (context) => const EmployeeTypesScreen(),
          '/add-user-type': (context) => const AddUserTypeScreen(),
          '/shifts': (context) => const ShiftsScreen(),
          '/add-shift': (context) => const AddShiftScreen(),
          '/attendance': (context) => const AttendanceTrackerScreen(),
          '/leave': (context) => const Scaffold(body: Center(child: Text("Leave Screen"))),
          '/roles': (context) => const Scaffold(body: Center(child: Text("Roles & Permissions Screen"))),

          // routes for Finance section
          '/payroll-management': (context) => const PayrollManagementScreen(), // Payroll
          '/salary-configuration': (context) => const SalaryConfigurationScreen(),
          '/expense': (context) => const ExpenseManagementScreen(), // Expense
          '/add-expense': (context) => const AddExpenseScreen(),
          '/sales': (context) => const Scaffold(body: Center(child: Text("Sales Screen"))),
          '/tax-currency': (context) => const Scaffold(body: Center(child: Text("Tax & Currency Screen"))),

          // routes for Settings section
          '/branch-stations': (context) => const BranchStationsScreen(), // Station & Branch
          '/add-branch': (context) => const AddBranchScreen(),
          '/add-station': (context) => const AddStationScreen(),
          '/table-layout': (context) => const Scaffold(body: Center(child: Text("Table Layout Screen"))),
          '/system-preferences': (context) => const SystemPreferencesScreen(), // System Preferences
          '/invoice-branding': (context) => const InvoiceBrandingScreen(),
          '/default-tax-profiles': (context) => const DefaultTaxProfilesScreen(),
          '/number-format-setup': (context) => const NumberFormatSetupScreen(),
          '/template-list': (context) => const TemplateListScreen(),
          '/edit-template': (context) => const EditTemplateScreen(),

          // routes for Report section
          '/sales-report': (context) => const SalesReportScreen(),
          '/expense-report': (context) => const ExpenseReportScreen(),
          '/payroll-report': (context) => const PayrollReportScreen(),
          '/attendance-report': (context) => const AttendanceReportScreen(),
          '/customer-summary-report': (context) => const CustomerSummaryReportScreen(),
          
          '/add-invoice': (context) => const AddInvoiceScreen(),
          '/table-selection': (context) => const TableSelectionScreen(),
          '/add-food-items': (context) => const AddFoodItemsScreen(),
          '/add-food-items-options': (context) => const AddFoodItemsOptionsScreen(),
          '/kitchen': (context) => const KitchenScreen(),
          '/payment': (context) => const PaymentScreen(),
          '/add-customer': (context) => const AddCustomerScreen(),
          '/add-expenses': (context) => const AddExpensesScreen(),
          '/add-revenue': (context) => const AddRevenueScreen(),
          '/mark-attendance': (context) => const MarkAttendanceScreen(),
          '/attendance-details': (context) => const AttendanceDetailsScreen(),
          '/invoice-history': (context) => const InvoiceHistoryScreen(),
        },
      ),
    );
  }
}