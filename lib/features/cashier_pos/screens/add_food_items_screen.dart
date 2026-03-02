import 'package:flutter/material.dart';
import 'package:hotel_management_system/data/models/invoice.dart';
import 'package:hotel_management_system/providers/cashier_provider.dart';
import 'package:hotel_management_system/providers/table_provider.dart';
import 'package:hotel_management_system/utils/appColors.dart';
import 'package:provider/provider.dart';

class AddFoodItemsScreen extends StatefulWidget {
  const AddFoodItemsScreen({super.key});

  @override
  State<AddFoodItemsScreen> createState() => _AddFoodItemsScreenState();
}

class _AddFoodItemsScreenState extends State<AddFoodItemsScreen> {
  final List<Map<String, dynamic>> _foodItems = [
    {'id': '1', 'name': 'Mixed Salad Bonb Salad', 'price': 350.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': true},
    {'id': '2', 'name': 'Classic Burger', 'price': 900.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': true},
    {'id': '3', 'name': 'Beef Kottu Roti', 'price': 1200.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': false},
    {'id': '4', 'name': 'Ice Cream Sundae', 'price': 600.00, 'image': 'assets/images/icecream.jpg', 'category': 'food', 'has_options': false},
    {'id': '5', 'name': 'Mixed Salad Bonb Salad', 'price': 6.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': false},
    {'id': '6', 'name': 'Mixed Salad Bonb Salad', 'price': 8.50, 'image': 'assets/images/icecream.jpg', 'category': 'food', 'has_options': false},
    {'id': '7', 'name': 'Mixed Salad Bonb Salad', 'price': 6.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': false},
    {'id': '8', 'name': 'Mixed Salad Bonb Salad', 'price': 8.50, 'image': 'assets/images/icecream.jpg', 'category': 'food', 'has_options': false},
    {'id': '9', 'name': 'Mixed Salad Bonb Salad', 'price': 6.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': false},
    {'id': '10', 'name': 'Mixed Salad Bonb Salad', 'price': 8.50, 'image': 'assets/images/icecream.jpg', 'category': 'food', 'has_options': false},
    {'id': '11', 'name': 'Mixed Salad Bonb Salad', 'price': 6.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': false},
    {'id': '12', 'name': 'Mixed Salad Bonb Salad', 'price': 8.50, 'image': 'assets/images/icecream.jpg', 'category': 'food', 'has_options': false},
    {'id': '13', 'name': 'Mixed Salad Bonb Salad', 'price': 6.00, 'image': 'assets/images/burger.jpg', 'category': 'food', 'has_options': false},
    {'id': '14', 'name': 'Mixed Salad Bonb Salad', 'price': 8.50, 'image': 'assets/images/icecream.jpg', 'category': 'food', 'has_options': false},
  ];

  final List<Map<String, dynamic>> _subCategories = [
      {'name': 'All', 'icon': 'assets/icons/all.png', 'count': 116},
      {'name': 'Pizza', 'icon': 'assets/icons/pizza.png', 'count': 20},
      {'name': 'Burger', 'icon': 'assets/icons/burger.png', 'count': 15},
      {'name': 'Chicken', 'icon': 'assets/icons/leg.png', 'count': 10},
      {'name': 'Bakery', 'icon': 'assets/icons/bread.png', 'count': 18},
      {'name': 'Seafood', 'icon': 'assets/icons/shrimp.png', 'count': 16},
      {'name': 'Seafood', 'icon': 'assets/icons/shrimp.png', 'count': 36},
      {'name': 'Seafood', 'icon': 'assets/icons/shrimp.png', 'count': 6},
  ];

  @override
  Widget build(BuildContext context) {
    final cashierProvider = context.watch<CashierProvider>();
    final tableProvider = context.watch<TableProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 1000;
    
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            _buildCustomHeader(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: isSmallScreen 
                  ? _buildMobileLayout(cashierProvider, tableProvider)
                  : _buildDesktopLayout(cashierProvider, tableProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLayout(CashierProvider cashierProvider, TableProvider tableProvider) {
    return Column(
      children: [
        Expanded(
          flex: 7,
          child: _buildMenuPanel(cashierProvider, tableProvider.selectedTable),
        ),
        const SizedBox(height: 16),
        Expanded(
          flex: 4,
          child: _buildCartPanel(cashierProvider, tableProvider),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(CashierProvider cashierProvider, TableProvider tableProvider) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 7,
          child: _buildMenuPanel(cashierProvider, tableProvider.selectedTable),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 4,
          child: _buildCartPanel(cashierProvider, tableProvider),
        ),
      ],
    );
  }

  Widget _buildCustomHeader() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 800;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      color: AppColors.white,
      child: isSmallScreen 
        ? Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.customGrey900,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.home, color: AppColors.customOrange, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Cashier', 
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.customGreen.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 32,
                    height: 32,
                    // decoration: BoxDecoration(
                    //   color: AppColors.customGrey100,
                    //   borderRadius: BorderRadius.circular(8),
                    //   border: Border.all(color: AppColors.customGrey300, width: 1),
                    // ),
                    child: Stack(
                      children: [
                        const Center(
                          child: Icon(
                            Icons.notifications_outlined,
                            color: AppColors.customGrey800,
                            size: 18,
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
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
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Jonh Wick', 
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'Cashier', 
                          style: TextStyle(color: AppColors.grey, fontSize: 10),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [            
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.customGrey900,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.home, color: AppColors.customOrange, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Text('Cashier', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.customGreen.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 18),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    width: 40,
                    height: 40,
                    // decoration: BoxDecoration(
                    //   color: AppColors.customGrey100,
                    //   borderRadius: BorderRadius.circular(8),
                    //   border: Border.all(color: AppColors.customGrey300, width: 1),
                    // ),
                    child: Stack(
                      children: [
                        const Center(
                          child: Icon(
                            Icons.notifications_outlined,
                            color: AppColors.customGrey800,
                            size: 20,
                          ),
                        ),
                        Positioned(
                          top: 7,
                          right: 7,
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
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jonh Wick', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Cashier', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ],
          ),
    );
  }

  Widget _buildStyledDropdown(String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.customGrey300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(hint, style: const TextStyle(color: AppColors.grey)),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_drop_down, color: AppColors.grey),
        ],
      ),
    );
  }

  Widget _buildMenuPanel(CashierProvider provider, int? selectedTable) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 1000;
    final isMediumScreen = screenWidth < 1400;
    
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Top row with ticket info and controls
          _buildTopControlsSection(selectedTable, isSmallScreen, isMediumScreen),
          
          // Category and search section
          _buildCategorySearchSection(provider, isSmallScreen, isMediumScreen),
          
          // Sub-category filter
          _buildSubCategoryFilter(provider),
          const SizedBox(height: 12),

          // Food items grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: _buildResponsiveGrid(provider, screenWidth),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopControlsSection(int? selectedTable, bool isSmallScreen, bool isMediumScreen) {
    if (isSmallScreen) {
      return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.customGrey100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'TKT 001   Table - ${selectedTable ?? 'N/A'}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildStyledDropdown('Waiter'),
                  const SizedBox(width: 12),
                  _buildStyledDropdown('Customer'),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/add-customer');
                    },
                    icon: const Icon(Icons.person_add, size: 16),
                    label: const Text('Add Customer'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.customBrightBlue,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.customGrey100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'TKT 001   Table - ${selectedTable ?? 'N/A'}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          const SizedBox(width: 16),
          if (!isMediumScreen) ...[
            _buildStyledDropdown('Waiter'),
            const SizedBox(width: 12),
            _buildStyledDropdown('Customer'),
            const SizedBox(width: 12),
          ],
          if (isMediumScreen)
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStyledDropdown('Waiter'),
                    const SizedBox(width: 12),
                    _buildStyledDropdown('Customer'),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/add-customer');
            },
            icon: const Icon(Icons.person_add, size: 16),
            label: Text(isMediumScreen ? 'Add Customer' : 'Add Customer'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.customBrightBlue,
              foregroundColor: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
          if (!isMediumScreen) const Spacer(),
        ],
      ),
    );
  }

  Widget _buildCategorySearchSection(CashierProvider provider, bool isSmallScreen, bool isMediumScreen) {
    if (isSmallScreen) {
      return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryChip('food', 'Food', provider),
                  _buildCategoryChip('beverages', 'Beverages', provider),
                  _buildCategoryChip('non-food', 'Non-Food', provider),
                  _buildCategoryChip('liquor', 'Liquor', provider),
                  _buildCategoryChip('services', 'Services', provider),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 40,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.customGrey300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.customGrey300),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                ),
              ),
            ),
          ],
        ),
      );
    }
    
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryChip('food', 'Food', provider),
                  _buildCategoryChip('beverages', 'Beverages', provider),
                  _buildCategoryChip('non-food', 'Non-Food', provider),
                  _buildCategoryChip('liquor', 'Liquor', provider),
                  _buildCategoryChip('services', 'Services', provider),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: isMediumScreen ? 200 : 250,
            height: 40,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search, size: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.customGrey300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.customGrey300),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveGrid(CashierProvider provider, double screenWidth) {
    int crossAxisCount;
    double childAspectRatio;
    
    if (screenWidth < 600) {
      crossAxisCount = 2;
      childAspectRatio = 0.75;
    } else if (screenWidth < 900) {
      crossAxisCount = 3;
      childAspectRatio = 0.8;
    } else if (screenWidth < 1200) {
      crossAxisCount = 4;
      childAspectRatio = 0.85;
    } else if (screenWidth < 1600) {
      crossAxisCount = 5;
      childAspectRatio = 0.85;
    } else {
      crossAxisCount = 6;
      childAspectRatio = 0.85;
    }
    
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _foodItems.length,
      itemBuilder: (context, index) {
        final item = _foodItems[index];
        return _buildFoodItemCard(item, provider);
      },
    );
  }

  Widget _buildCategoryChip(String categoryKey, String label, CashierProvider provider) {
    bool isSelected = provider.selectedCategory == categoryKey;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            provider.setCategory(categoryKey);
          }
        },
        selectedColor: AppColors.customGreen,
        backgroundColor: AppColors.customGrey100,
        labelStyle: TextStyle(
          color: isSelected ? AppColors.white : AppColors.black,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: isSelected ? AppColors.customGreen : AppColors.customGrey300),
        ),
      ),
    );
  }

  Widget _buildSubCategoryFilter(CashierProvider provider) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _subCategories.length,
        itemBuilder: (context, index) {
          final subCategory = _subCategories[index];
          bool isSelected = provider.selectedSubCategory == subCategory['name'];
          
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                provider.setSubCategory(subCategory['name'] as String);
              },
              child: Container(
                width: 110,
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                  color: isSelected 
                    ? AppColors.customGreen 
                    : AppColors.customGrey800,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      subCategory['icon'],
                      width: 28,
                      height: 28,
                      color: isSelected ? AppColors.white : AppColors.customGreen,
                      errorBuilder: (context, error, stackTrace) {
                         return Icon(Icons.category, color: isSelected ? AppColors.white : AppColors.customGreen, size: 28);
                      }
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subCategory['name'],
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${subCategory['count']} items',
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

  Widget _buildFoodItemCard(Map<String, dynamic> item, CashierProvider provider) {
    return GestureDetector(
      onTap: () {
        if (item['has_options'] == true) {
          Navigator.pushNamed(context, '/add-food-items-options', arguments: item);
        } else {
          provider.addToCart(InvoiceItem(
            productId: item['id'],
            name: item['name'],
            price: item['price'],
            quantity: 1,
          ));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${item['name']} added to cart'),
              duration: const Duration(seconds: 1),
              backgroundColor: AppColors.customGreen,
            ),
          );
        }
      },
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                child: Image.asset(item['image'], fit: BoxFit.cover, 
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.fastfood, color: AppColors.grey);
                  }
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['name'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis,),
                  const SizedBox(height: 4),
                  Text(
                    'Rs.${item['price'].toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 12, color: AppColors.customBrightBlue, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartPanel(CashierProvider cashierProvider, TableProvider tableProvider) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Row(
              children: [
                _buildHeaderActionButton(label: 'Dine In', icon: Icons.deck, isSelected: true),
                const Spacer(),
                _buildHeaderActionButton(label: 'View Kitchen', icon: Icons.kitchen),
                const SizedBox(width: 8),
                _buildHeaderActionButton(label: 'Add Invoice', icon: Icons.add, isGreen: true),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Table ${tableProvider.selectedTable ?? 'N/A'}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.fullscreen, color: Colors.grey[700]),
                    const SizedBox(width: 8),
                    const Text('Dine in', style: TextStyle(fontSize: 16)),
                    const Icon(Icons.arrow_drop_down),
                  ],
                )
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: cashierProvider.cartItems.isEmpty
                ? const Center(child: Text('Cart is empty.'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: cashierProvider.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cashierProvider.cartItems[index];
                      return _buildCartItemTile(item, cashierProvider);
                    },
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                  ),
          ),
          if (cashierProvider.cartItems.isNotEmpty) _buildCartFooter(cashierProvider),
        ],
      ),
    );
  }

  Widget _buildHeaderActionButton({required String label, required IconData icon, bool isSelected = false, bool isGreen = false}) {
    return TextButton.icon(
      onPressed: () {
        if (label == 'View Kitchen') {
          Navigator.pushNamed(context, '/kitchen');
        } else if (label == 'Add Invoice') {
          Navigator.popUntil(context, ModalRoute.withName('/'));
        }
      },
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: isGreen ? AppColors.white : (isSelected ? AppColors.customBrightBlue : AppColors.customGrey800),
        backgroundColor: isGreen ? AppColors.customGreen : (isSelected ? AppColors.customBlue.withOpacity(0.1) : AppColors.customGrey300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildCartItemTile(InvoiceItem item, CashierProvider provider) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.customGrey100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                const Text(
                  'nec amet, facilisis vitae quis',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rs.${(item.price * item.quantity).toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 4),
              Text(
                '${item.price.toStringAsFixed(2)} X ${item.quantity}',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Row(
            children: [
              _buildQuantityButton(
                icon: Icons.remove,
                color: AppColors.customRed.withOpacity(0.2),
                iconColor: AppColors.customRed,
                onTap: () => provider.decrementQuantity(item.productId),
              ),
              const SizedBox(width: 8),
              Text(item.quantity.toString(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              _buildQuantityButton(
                icon: Icons.add,
                color: AppColors.customGreen.withOpacity(0.2),
                iconColor: AppColors.customGreen,
                onTap: () => provider.incrementQuantity(item.productId),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildQuantityButton({required IconData icon, required Color color, required Color iconColor, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 18),
      ),
    );
  }

  Widget _buildCartFooter(CashierProvider provider) {
    const double standardCharge = 50.00;
    final double total = provider.subtotal + standardCharge;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.customGrey100,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal', style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text(
                provider.subtotal.toStringAsFixed(2),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Standard', style: TextStyle(color: Colors.grey, fontSize: 16)),
              Text(
                standardCharge.toStringAsFixed(2),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              Text(
                total.toStringAsFixed(2),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Order Sent to Kitchen!'), backgroundColor: AppColors.customGreen),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.customBlue,
              foregroundColor: AppColors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.send_outlined, size: 18),
                SizedBox(width: 8),
                Text('Send To Kitchen', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    provider.clearCart();
                    Navigator.popUntil(context, ModalRoute.withName('/'));
                  },
                  icon: const Icon(Icons.close, size: 18),
                  label: const Text('Close Bill'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.customRed,
                    foregroundColor: AppColors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/payment');
                  },
                  icon: const Icon(Icons.attach_money, size: 18),
                  label: const Text('Payment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.customGreen,
                    foregroundColor: AppColors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}