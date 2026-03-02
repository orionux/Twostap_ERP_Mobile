import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hotel_management_system/providers/invoice_provider.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class AddInvoiceScreen extends StatelessWidget {
  const AddInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final invoiceProvider = Provider.of<InvoiceProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.customBlack),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('New Invoice', style: TextStyle(color: AppColors.customBlack)),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top row: Delivery + Take Away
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
                            Navigator.pop(context);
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
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Bottom: Dine In full width
                  Expanded(
                    child: _ActionTile(
                      color: AppColors.customBlueAccent,
                      label: 'Dine In',
                      asset: 'assets/icons/chair.png',
                      iconSize: 32.0,
                      onTap: () {
                        invoiceProvider.setInvoiceType('dinein');
                        Navigator.pop(context);
                        Navigator.pushNamed(context, '/table-selection');
                      },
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