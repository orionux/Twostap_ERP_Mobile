import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class AddEmployeeScreen extends StatefulWidget {
  const AddEmployeeScreen({super.key});

  @override
  State<AddEmployeeScreen> createState() => _AddEmployeeScreenState();
}

class _AddEmployeeScreenState extends State<AddEmployeeScreen> {
  String? _status = 'Active';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Employees',
              iconAssetPath: 'assets/icons/staff.png',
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
        const Text('Add Employee', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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
    return Column(
      children: [
        // Row 1
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTextField('Title*')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('Name*')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('NIC*')),
          ],
        ),
        const SizedBox(height: 24),
        // Row 2
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTextField('Phone 1*')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('Phone 2')),
            const SizedBox(width: 24),
            Expanded(child: _buildTextField('Email*')),
          ],
        ),
        const SizedBox(height: 24),
        // Row 3
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildDropdownField('Employee Type*')),
            const SizedBox(width: 24),
            Expanded(child: _buildDropdownField('Shift*')),
            const SizedBox(width: 24),
            Expanded(child: _buildDropdownField('Branch')),
          ],
        ),
        const SizedBox(height: 24),
        // Row 4
        Row(
          children: [
            Expanded(child: _buildDropdownField('Station')),
            const Spacer(flex: 2), // Add a spacer to push the field to the left
          ],
        ),
      ],
    );
  }

  Widget _buildStatusSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Status*', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          children: [
            Radio<String>(value: 'Active', groupValue: _status, onChanged: (value) => setState(() => _status = 'Active')),
            const Text('Active'),
            const SizedBox(width: 24),
            Radio<String>(value: 'Inactive', groupValue: _status, onChanged: (value) => setState(() => _status = 'Inactive')),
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
            // Add employee logic here
            Navigator.of(context).pop();
          },
          icon: Image.asset('assets/icons/checkMark.png', width: 18, height: 18, color: AppColors.white),
          label: const Text('Add Employee'),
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
  
  // --- Helper Widgets ---

  Widget _buildTextField(String label, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          maxLines: maxLines,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.customGrey300)),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: DropdownButtonFormField<String>(
            items: const [],
            onChanged: (value) {},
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
}