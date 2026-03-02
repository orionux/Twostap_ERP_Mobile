import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hotel_management_system/data/models/invoice.dart';
import 'package:hotel_management_system/providers/table_provider.dart';
import 'package:provider/provider.dart';
import 'package:hotel_management_system/providers/cashier_provider.dart';
import 'package:hotel_management_system/providers/invoice_provider.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class CashierStartScreen extends StatefulWidget {
  const CashierStartScreen({super.key});

  @override
  State<CashierStartScreen> createState() => _CashierStartScreenState();
}

class _InvoiceTypeOverlay extends StatelessWidget {
  final InvoiceProvider invoiceProvider;
  final VoidCallback onClose;

  const _InvoiceTypeOverlay({
    required this.invoiceProvider,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _ActionTile(
                      color: AppColors.customGreen,
                      label: 'Delivery',
                      asset: 'assets/icons/delivery.png',
                      iconSize: 32.0,
                      onTap: () {
                        invoiceProvider.setInvoiceType('delivery');
                        onClose();
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _ActionTile(
                      color: AppColors.customSkyBlue,
                      label: 'Take Away',
                      asset: 'assets/icons/takeaway.png',
                      iconSize: 32.0,
                      onTap: () {
                        invoiceProvider.setInvoiceType('takeaway');
                        onClose();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _ActionTile(
                color: AppColors.customBlueAccent,
                label: 'Dine In',
                asset: 'assets/icons/chair.png',
                iconSize: 32.0,
                onTap: () {
                  invoiceProvider.setInvoiceType('dinein');
                  onClose();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final Color color;
  final String label;
  final String? asset;
  final VoidCallback onTap;
  final double iconSize;

  const _ActionTile({
    required this.color,
    required this.label,
    required this.onTap,
    this.asset,
    this.iconSize = 32.0,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (asset != null) ...[
              Image.asset(asset!, height: iconSize, color: AppColors.white),
              const SizedBox(height: 10),
            ],
            Text(
              label,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CashierStartScreenState extends State<CashierStartScreen> {
  bool _showInvoiceTypeOverlay = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TableProvider>(context, listen: false).loadOccupiedTables();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cashierProvider = Provider.of<CashierProvider>(context);
    final invoiceProvider = Provider.of<InvoiceProvider>(context);
    final tableProvider = Provider.of<TableProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeaderBar(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Column(
                              children: [
                                _buildFirstRowControls(cashierProvider),
                                const SizedBox(height: 12),
                                _buildCategoryTabs(cashierProvider),
                                const SizedBox(height: 12),
                                _buildSubCategoriesAndSearch(cashierProvider),
                                const SizedBox(height: 12),
                                Expanded(child: _buildProductsGrid(cashierProvider)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              _buildRightTopButtons(invoiceProvider),
                              const SizedBox(height: 12),
                              Expanded(
                                child: invoiceProvider.selectedInvoiceType == 'dinein'
                                    ? _buildTableSelectionInSidebar(tableProvider, invoiceProvider)
                                    : _buildOrderDisplay(cashierProvider),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_showInvoiceTypeOverlay)
              ModalBarrier(
                color: AppColors.customBlack,
                dismissible: true,
                onDismiss: () => setState(() => _showInvoiceTypeOverlay = false),
              ),
            if (_showInvoiceTypeOverlay)
              _InvoiceTypeOverlay(
                invoiceProvider: invoiceProvider,
                onClose: () => setState(() => _showInvoiceTypeOverlay = false),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/item-master'),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.customGrey800,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.home,
                    color: AppColors.customOrange,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Cashier',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.customGrey800,
                ),
              ),
              const SizedBox(width: 8),
              // MODIFIED: Wrapped icon for navigation to Mark Attendance screen
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/mark-attendance'),
                child: const Icon(Icons.arrow_forward_ios, color: AppColors.customGreen, size: 16),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/mark-attendance'),
                 child: _buildActionButton('Attendance', Icons.person, AppColors.customIndigoBlue)
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/add-revenue'),
                child: _buildActionButton('Revenue', Icons.attach_money, AppColors.customBlue),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/add-expenses'),
                child: _buildActionButton('Expenses', Icons.money_off, AppColors.customOrange),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/invoice-history'),
                child: _buildActionButton('Invoice History', Icons.history, AppColors.customViolet),
              ),
              const SizedBox(width: 12),
              _buildActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue),
              const SizedBox(width: 12),
              _buildActionButton('Tables', Icons.table_restaurant, AppColors.customBlue),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                // decoration: BoxDecoration(
                //   color: AppColors.white,
                //   borderRadius: BorderRadius.circular(20),
                //   border: Border.all(
                //     color: AppColors.customGrey300,
                //     width: 1,
                //   ),
                //   boxShadow: [
                //     BoxShadow(
                //       color: AppColors.black.withOpacity(0.1),
                //       blurRadius: 4,
                //       offset: const Offset(0, 2),
                //     ),
                //   ],
                // ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(
                        Icons.notifications,
                        color: AppColors.grey,
                        size: 20,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.customGreen,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.customGreen,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.person,
                  color: AppColors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jonh Wick',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Cashier',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: AppColors.white,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFirstRowControls(CashierProvider provider) {
    return SizedBox(
      height: 50,
      child: Row(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => _showWaiterDropdown(context, provider),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.customGrey300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        provider.selectedWaiter ?? 'Waiter',
                        style: TextStyle(
                          fontSize: 14,
                          color: provider.selectedWaiter != null ? AppColors.black : AppColors.grey,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_drop_down, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () => _showCustomerDropdown(context, provider),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.customGrey300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        provider.selectedCustomer ?? 'Customer',
                        style: TextStyle(
                          fontSize: 14,
                          color: provider.selectedCustomer != null ? AppColors.black : AppColors.grey,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_drop_down, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/add-customer');
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.customBrightBlue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.person_add,
                        color: AppColors.white,
                        size: 16,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Add Customer',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs(CashierProvider provider) {
    final categories = ['food', 'beverages', 'non-food', 'Liquor', 'Services'];

    return SizedBox(
      height: 50,
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: categories.map((category) {
                bool isSelected = provider.selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      provider.setCategory(category);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.customGreen : AppColors.transparentBlack,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppColors.customGreen : AppColors.customGrey300,
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected ? AppColors.white : AppColors.customGrey800,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 260,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.customGrey300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Text(
                    'Search...',
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 14,
                    ),
                  ),
                ),
                Icon(Icons.search, size: 16, color: AppColors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubCategoriesAndSearch(CashierProvider provider) {
    return Row(
      children: [
        Expanded(
          child: _buildSubCategories(provider),
        ),
      ],
    );
  }

  Widget _buildSubCategories(CashierProvider provider) {
    final subCategories = [
      {'name': 'All', 'icon': 'all.png', 'count': 116, 'isSelected': true},
      {'name': 'Pizza', 'icon': 'pizza.png', 'count': 20, 'isSelected': false},
      {'name': 'Burger', 'icon': 'burger.png', 'count': 15, 'isSelected': false},
      {'name': 'Chicken', 'icon': 'leg.png', 'count': 10, 'isSelected': false},
      {'name': 'Bakery', 'icon': 'bread.png', 'count': 18, 'isSelected': false},
      {'name': 'Seafood', 'icon': 'shrimp.png', 'count': 16, 'isSelected': false},
    ];

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: subCategories.length,
        itemBuilder: (context, index) {
          final category = subCategories[index];
          bool isSelected = provider.selectedSubCategory == category['name'];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                provider.setSubCategory(category['name'] as String);
              },
              child: Container(
                width: 110,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.customGreen : AppColors.customGrey800,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/icons/${category['icon']}',
                      width: 20,
                      height: 20,
                      color: isSelected ? AppColors.black : AppColors.customGreen,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      category['name'] as String,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${category['count']} items',
                      style: const TextStyle(
                        color: AppColors.customWhite,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductsGrid(CashierProvider provider) {
    final products = [
      {'id': '1', 'name': 'Mixed Salad Bonb Salad', 'price': 6.00, 'image': 'burger.jpg', 'available': true},
      {'id': '2', 'name': 'Mixed Salad Bonb Salad', 'price': 8.50, 'image': 'icecream.jpg', 'available': true},
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        childAspectRatio: 0.8,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(
          onTap: () {
            provider.addToCart(InvoiceItem(
              productId: product['id'] as String,
              name: product['name'] as String,
              price: product['price'] as double,
              quantity: 1,
            ));
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      image: DecorationImage(
                        image: AssetImage('assets/images/${product['image']}'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        if (product['available'] as bool)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: AppColors.customGreen,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.circle,
                                color: AppColors.white,
                                size: 10,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product['name'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          '\$${(product['price'] as double).toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.customGreen,
                          ),
                        ),
                      ],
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

  void _showWaiterDropdown(BuildContext context, CashierProvider provider) {
    final waiters = ['John Doe', 'Jane Smith', 'Mike Johnson', 'Sarah Wilson'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Waiter'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: waiters.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(waiters[index]),
                  onTap: () {
                    provider.setWaiter(waiters[index]);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showCustomerDropdown(BuildContext context, CashierProvider provider) {
    final customers = ['Regular Customer', 'VIP Customer', 'New Customer'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Customer'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: customers.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(customers[index]),
                  onTap: () {
                    provider.setCustomer(customers[index]);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderDisplay(CashierProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Widget _buildRightTopButtons(InvoiceProvider provider) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.customGrey300,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home, color: AppColors.grey, size: 16),
                SizedBox(width: 6),
                Text(
                  'View Kitchen',
                  style: TextStyle(color: AppColors.grey, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              setState(() => _showInvoiceTypeOverlay = true);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.customGreen,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, color: AppColors.white, size: 16),
                  SizedBox(width: 6),
                  Text(
                    'Add Invoice',
                    style: TextStyle(color: AppColors.white, fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTableSelectionInSidebar(TableProvider tableProvider, InvoiceProvider invoiceProvider) {
    final reservedTables = [2, 6];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: AppColors.customBlueAccent,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.link,
                  color: AppColors.white,
                  size: 16,
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'Select the Table',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.black,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      'Flow 1',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      invoiceProvider.setInvoiceType('');
                      tableProvider.clearSelection();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.grey,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1,
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  final tableNumber = index + 1;
                  final isReserved = reservedTables.contains(tableNumber);
                  final isSelected = tableProvider.selectedTable == tableNumber;

                  return GestureDetector(
                    onTap: () {
                      if (!isReserved) {
                        tableProvider.selectTable(tableNumber);
                        Navigator.pushNamed(context, '/add-food-items');
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isReserved
                            ? AppColors.customRed
                            : isSelected
                                ? AppColors.customBlue
                                : AppColors.customGrey300,
                        borderRadius: BorderRadius.circular(6),
                        border: isSelected ? Border.all(color: AppColors.customBlue, width: 2) : null,
                      ),
                      child: Center(
                        child: Text(
                          tableNumber.toString(),
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}