import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class AddCategoryScreen extends StatefulWidget {
  const AddCategoryScreen({super.key});

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  String? _status = 'Active';
  String? _selectedParentCategory;
  String? _selectedType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Category',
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
          _buildFormFields(),
          const SizedBox(height: 24),
          _buildStatusSelector(),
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
        const Text('Add Category', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  Widget _buildFormFields() {
    // MODIFICATION: Defining the list of items for the dropdowns
    final List<String> parentCategoryItems = ['Main', 'Sub'];
    final List<String> typeItems = ['Service', 'Item', 'Package'];

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTextField('Name*')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('Code*')),
            const SizedBox(width: 24),
            Expanded(
              child: _buildDropdownField(
                'Parent Category*',
                hintText: 'Main/Sub',
                items: parentCategoryItems,
                value: _selectedParentCategory,
                onChanged: (newValue) {
                  setState(() {
                    _selectedParentCategory = newValue;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTextField('Category name*')),
            const SizedBox(width: 24),
            Expanded(
              child: _buildDropdownField(
                'Type*',
                hintText: 'Service / Item / Package',
                items: typeItems,
                value: _selectedType,
                onChanged: (newValue) {
                  setState(() {
                    _selectedType = newValue;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: TextFormField(
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label, {
    String? hintText,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: DropdownButtonFormField<String>(
            value: value,
            hint: hintText != null ? Text(hintText) : null,
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Status*', style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          children: [
            Radio<String>(value: 'Active', groupValue: _status, onChanged: (value) => setState(() => _status = value)),
            const Text('Active'),
            const SizedBox(width: 24),
            Radio<String>(value: 'Inactive', groupValue: _status, onChanged: (value) => setState(() => _status = value)),
            const Text('Inactive'),
          ],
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
            // Add category logic here
            Navigator.of(context).pop();
          },
          icon: Image.asset(
            'assets/icons/checkMark.png',
            width: 18,
            height: 18,
            color: AppColors.white,
          ),
          label: const Text('Add Category'),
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