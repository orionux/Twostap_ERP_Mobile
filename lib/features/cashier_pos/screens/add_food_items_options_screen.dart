import 'package:flutter/material.dart';
import 'package:hotel_management_system/data/models/invoice.dart';
import 'package:hotel_management_system/providers/cashier_provider.dart';
import 'package:hotel_management_system/providers/table_provider.dart';
import 'package:hotel_management_system/utils/appColors.dart';
import 'package:provider/provider.dart';

class AddFoodItemsOptionsScreen extends StatefulWidget {
  const AddFoodItemsOptionsScreen({super.key});

  @override
  State<AddFoodItemsOptionsScreen> createState() => _AddFoodItemsOptionsScreenState();
}

class _AddFoodItemsOptionsScreenState extends State<AddFoodItemsOptionsScreen> {
  int quantity = 1;
  String _kitchenNote = ''; // State for the kitchen note
  Map<String, int> selectedSauces = {
    "sauce_group_1": 0,
    "sauce_group_2": 0,
    "sauce_group_3": 0,
    "sauce_group_4": 0,
    "sauce_group_5": 0,
    "sauce_group_6": 0,
  };

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final cashierProvider = context.watch<CashierProvider>();
    final tableProvider = context.watch<TableProvider>();

    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            _buildCustomHeader(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: _buildItemOptionsPanel(context, item, cashierProvider),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: _buildCartPanel(cashierProvider, tableProvider, context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemOptionsPanel(BuildContext context, Map<String, dynamic> item, CashierProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    item['image'],
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (c, o, s) => Container(width: 150, height: 150, color: AppColors.customGrey100, child: const Icon(Icons.error)),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['name'], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text('Rs ${item['price'].toStringAsFixed(2)}', style: const TextStyle(fontSize: 24, color: AppColors.customBrightBlue, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildDialogQuantityButton(
                            icon: Icons.remove,
                            onTap: () => setState(() { if(quantity > 1) quantity--; })
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Text(quantity.toString(), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          ),
                          _buildDialogQuantityButton(
                            icon: Icons.add,
                            onTap: () => setState(() => quantity++)
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    SizedBox(
                      width: 120,
                      height: 48,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.customGrey800,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Close'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 120,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                           provider.addToCart(InvoiceItem(
                            productId: item['id'],
                            name: item['name'],
                            price: item['price'],
                            quantity: quantity,
                          ));
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$quantity x ${item['name']} added to cart'),
                              backgroundColor: AppColors.customGreen,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.customGreen,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Add'),
                      ),
                    ),
                  ],
                )
              ],
            ),
            const Divider(height: 40),
            _buildKitchenNoteField(),
            const SizedBox(height: 24),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              childAspectRatio: 2.2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _buildSauceSelectionCard(
                  "Select Sauce",
                  selectedSauces["sauce_group_1"]!,
                  (val) => setState(() => selectedSauces["sauce_group_1"] = val!),
                ),
                 _buildSauceSelectionCard(
                  "Select Sauce",
                  selectedSauces["sauce_group_2"]!,
                  (val) => setState(() => selectedSauces["sauce_group_2"] = val!),
                ),
                _buildSauceSelectionCard(
                  "Select Sauce",
                  selectedSauces["sauce_group_3"]!,
                  (val) => setState(() => selectedSauces["sauce_group_3"] = val!),
                ),
                _buildSauceSelectionCard(
                  "Select Sauce",
                  selectedSauces["sauce_group_4"]!,
                  (val) => setState(() => selectedSauces["sauce_group_4"] = val!),
                ),
                 _buildSauceSelectionCard(
                  "Select Sauce",
                  selectedSauces["sauce_group_5"]!,
                  (val) => setState(() => selectedSauces["sauce_group_5"] = val!),
                ),
                _buildSauceSelectionCard(
                  "Select Sauce",
                  selectedSauces["sauce_group_6"]!,
                  (val) => setState(() => selectedSauces["sauce_group_6"] = val!),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKitchenNoteField() {
    return GestureDetector(
      onTap: () {
        _showKitchenNoteDialog(context);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.customGrey300),
        ),
        child: Text(
          _kitchenNote.isEmpty ? 'Kitchen Note' : _kitchenNote,
          style: TextStyle(
            color: _kitchenNote.isEmpty ? Colors.grey[600] : Colors.black,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Future<void> _showKitchenNoteDialog(BuildContext context) async {
    final TextEditingController noteController = TextEditingController(text: _kitchenNote);

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kitchen Note',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: noteController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Enter any special instructions...',
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(color: AppColors.customViolet, fontSize: 16),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _kitchenNote = noteController.text;
                        });
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.customGreen,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCustomHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      color: AppColors.white,
      child: Row(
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
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Jonh Wick', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Cashier', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                ],
              ),
              const SizedBox(width: 12),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCartPanel(CashierProvider cashierProvider, TableProvider tableProvider, BuildContext context) {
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
                _buildHeaderActionButton(label: 'Add Invoice', icon: Icons.add, isGreen: true, context: context),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Table ${tableProvider.selectedTable ?? 'N/A'}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
          if (cashierProvider.cartItems.isNotEmpty) _buildCartFooter(cashierProvider, context),
        ],
      ),
    );
  }

  Widget _buildHeaderActionButton({required String label, required IconData icon, bool isSelected = false, bool isGreen = false, BuildContext? context}) {
    return TextButton.icon(
      onPressed: () {
        if (label == 'Add Invoice' && context != null) {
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

  Widget _buildCartFooter(CashierProvider provider, BuildContext context) {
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
                  onPressed: () {},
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

  Widget _buildDialogQuantityButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.customGrey300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 24),
      ),
    );
  }

  Widget _buildSauceSelectionCard(String title, int groupValue, ValueChanged<int?> onChanged) {
    final sauces = [
      {'name': 'No Sauce', 'price': 0.00},
      {'name': 'Garlic Sauce', 'price': 24.00},
      {'name': 'BBQ Sauce', 'price': 24.00},
      {'name': 'Chilli Sauce', 'price': 24.00},
      {'name': 'Sweet Chilli', 'price': 24.00},
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.customGrey300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: sauces.length,
              itemBuilder: (context, index) {
                final sauce = sauces[index];
                return SizedBox(
                  height: 30,
                  child: RadioListTile<int>(
                    title: Text('${sauce['name']} (+${sauce['price']})', style: const TextStyle(fontSize: 12)),
                    value: index,
                    groupValue: groupValue,
                    onChanged: onChanged,
                    contentPadding: EdgeInsets.zero,
                    activeColor: AppColors.customGreen,
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}