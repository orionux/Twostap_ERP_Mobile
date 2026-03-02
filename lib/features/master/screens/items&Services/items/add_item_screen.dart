import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  String? _status = 'Active';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Items',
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
          _buildResponsiveFormGrid(),
          const SizedBox(height: 24),
          _buildImageUploader(),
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
        const Text('Add Item', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  Widget _buildResponsiveFormGrid() {
    // Get screen width using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Calculate available width for the form 
    final availableWidth = screenWidth - 112; 
    
    // Determine columns based on screen width
    int crossAxisCount;
    double childAspectRatio;
    
    if (availableWidth < 600) {
      // Mobile - 1 column
      crossAxisCount = 1;
      childAspectRatio = 6.0;
    } else if (availableWidth < 900) {
      // Tablet - 2 columns
      crossAxisCount = 2;
      childAspectRatio = 5.0;
    } else {
      // Desktop - 3 columns
      crossAxisCount = 3;
      childAspectRatio = 4.5;
    }

    final formFields = [
      _buildTextField('Name*'),
      _buildTextField('Code*'),
      _buildDropdownField('Barcodes*'),
      _buildDropdownField('Measuring Unit*'),
      _buildTextField('Price Variant*'),
      _buildDropdownField('Reorder Level*'),
      _buildDropdownField('Category*'),
      _buildDropdownField('Subcategory*'),
      _buildDropdownField('Parent Item*'),
      _buildTextField('Pack/Carton Size*'),
      _buildDropdownField('Brand*'),
      _buildDropdownField('Supplier*'),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: formFields.length,
          itemBuilder: (context, index) => formFields[index],
        );
      },
    );
  }

  Widget _buildTextField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: const TextStyle(
            color: Colors.black54, 
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.customGrey300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.customGrey300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.customBrightBlue),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: const TextStyle(
            color: Colors.black54, 
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: DropdownButtonFormField<String>(
            items: const [],
            onChanged: (value) {},
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.customGrey300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.customGrey300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.customBrightBlue),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImageUploader() {
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth = screenWidth - 112;
    
    // Make image uploader responsive
    double uploaderWidth;
    if (availableWidth < 600) {
      uploaderWidth = availableWidth * 0.8; 
    } else if (availableWidth < 900) {
      uploaderWidth = availableWidth * 0.6; 
    } else {
      uploaderWidth = 400; // Fixed width on desktop
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Image*', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          height: 120,
          width: uploaderWidth,
          decoration: BoxDecoration(
            color: AppColors.customGrey100,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.customGrey300, style: BorderStyle.solid),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_upload_outlined, color: AppColors.grey, size: 32),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(color: AppColors.grey, fontSize: 12),
                    children: [
                      TextSpan(text: 'Drag & Drop files here or '),
                      TextSpan(
                        text: 'Choose File',
                        style: TextStyle(color: AppColors.customBlue),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Files supported: PDF, JPG, PNG | Maximum size: 5MB',
                  style: TextStyle(fontSize: 10, color: AppColors.grey),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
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
            Radio<String>(
              value: 'Active',
              groupValue: _status,
              onChanged: (value) => setState(() => _status = value),
            ),
            const Text('Active'),
            const SizedBox(width: 24),
            Radio<String>(
              value: 'Inactive',
              groupValue: _status,
              onChanged: (value) => setState(() => _status = value),
            ),
            const Text('Inactive'),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth = screenWidth - 112;
    
    // Make buttons stack on small screens
    if (availableWidth < 400) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: Image.asset(
              'assets/icons/cancel.png',
              width: 18,
              height: 18,
              color: AppColors.white,
            ),
            label: const Text('Cancel', style: TextStyle(fontWeight: FontWeight.bold)),
            style: TextButton.styleFrom(
              backgroundColor: AppColors.customOrange,
              foregroundColor: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {
              // Add item logic here
              Navigator.of(context).pop();
            },
            icon: Image.asset(
              'assets/icons/checkMark.png',
              width: 18,
              height: 18,
              color: AppColors.white,
            ),
            label: const Text('Add Item'),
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

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: Image.asset(
            'assets/icons/cancel.png',
            width: 18,
            height: 18,
            color: AppColors.white,
          ),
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
            // Add item logic here
            Navigator.of(context).pop();
          },
          icon: Image.asset(
            'assets/icons/checkMark.png',
            width: 18,
            height: 18,
            color: AppColors.white,
          ),
          label: const Text('Add Item'),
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