import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class CreateGrnScreen extends StatefulWidget {
  const CreateGrnScreen({super.key});

  @override
  State<CreateGrnScreen> createState() => _CreateGrnScreenState();
}

class _CreateGrnScreenState extends State<CreateGrnScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Inventory Management - GRN',
              iconAssetPath: 'assets/icons/services.png',
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: _buildFormArea(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormArea() {
    return Container(
      padding: const EdgeInsets.all(32.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFormHeader(),
          const SizedBox(height: 32),
          _buildTopFormFields(),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),
          _buildAddItemsSection(),
          const SizedBox(height: 24),
          _buildItemsTable(),
          const SizedBox(height: 32),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildFormHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Create GRN', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  Widget _buildTopFormFields() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildDropdownField('Supplier*')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('Invoice Number*')),
            const SizedBox(width: 24),
            Expanded(child: _buildDateField('Invoice Date*')),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildDateField('Date of Receipt*')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('Received By', initialValue: 'Admin 2')),
          ],
        ),
        const SizedBox(height: 24),
        _buildTextField('Reference Note', maxLines: 3),
      ],
    );
  }

  Widget _buildAddItemsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Add Items', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(flex: 2, child: _buildDropdownField('Product*')),
            const SizedBox(width: 16),
            Expanded(flex: 2, child: _buildDropdownField('Batch*')),
            const SizedBox(width: 16),
            Expanded(flex: 2, child: _buildDateField('Expire Date*')),
            const SizedBox(width: 16),
            Expanded(flex: 1, child: _buildTextField('Qty*')),
            const SizedBox(width: 16),
            Expanded(flex: 1, child: _buildTextField('Free Qty*')),
            const SizedBox(width: 16),
            Expanded(flex: 1, child: _buildTextField('Cost*')),
            const SizedBox(width: 16),
            Expanded(flex: 1, child: _buildTextField('MRP*')),
            const SizedBox(width: 16),
            Expanded(flex: 2, child: _buildTextField('Total Cost*')),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(onPressed: (){}, child: const Text('Clear'), style: ElevatedButton.styleFrom(backgroundColor: AppColors.customOrange, foregroundColor: AppColors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),)),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: (){}, child: const Text('Add'), style: ElevatedButton.styleFrom(backgroundColor: AppColors.customBrightBlue, foregroundColor: AppColors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),)),
          ],
        )
      ],
    );
  }

  Widget _buildItemsTable() {
    const headerStyle = TextStyle(fontWeight: FontWeight.bold, color: AppColors.white);
    
    // Get screen width using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Calculate available width for the table (subtract padding and margins)
    final availableWidth = screenWidth - 112; // 24 (outer padding) * 2 + 32 (container padding) * 2 = 112
    
    // Define responsive column widths based on percentage of available width
    final Map<String, double> columnWidths = {
      'Product': availableWidth * 0.23,      // 23% of available width
      'Batch': availableWidth * 0.16,        // 16% of available width
      'Qty': availableWidth * 0.10,          // 10% of available width
      'Free Qty': availableWidth * 0.12,     // 12% of available width
      'Unit Cost': availableWidth * 0.14,    // 14% of available width
      'MRP': availableWidth * 0.12,          // 12% of available width
      'Total Cost': availableWidth * 0.13    // 13% of available width
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Items Table', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        // Wrap the table in SingleChildScrollView for horizontal scrolling on very small screens
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.customGrey300),
            ),
            child: Column(
              children: [
                Container(
                  color: AppColors.customGrey800,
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
                            Expanded(
                              child: Text(
                                entry.key, 
                                style: headerStyle,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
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
                ),
                
                Container(
                  width: columnWidths.values.reduce((a, b) => a + b), // Total width of all columns
                  color: AppColors.customGrey100,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: Image.asset('assets/icons/cancel.png', width: 18, height: 18, color: AppColors.white),
          label: const Text('Cancel', style: TextStyle(fontWeight: FontWeight.bold)),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.customOrange,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton.icon(
          onPressed: () {
            // Create GRN logic here
            Navigator.of(context).pop();
          },
          icon: Image.asset('assets/icons/checkMark.png', width: 18, height: 18, color: AppColors.white),
          label: const Text('Create GRN'),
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

  Widget _buildTextField(String label, {int? maxLines = 1, String? initialValue}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: initialValue,
          maxLines: maxLines,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, {String? hintText}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          hint: hintText != null ? Text(hintText) : null,
          items: const [],
          onChanged: (value) {},
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
          ),
        ),
      ],
    );
  }
  
  Widget _buildDateField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            suffixIcon: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
          ),
        ),
      ],
    );
  }
}