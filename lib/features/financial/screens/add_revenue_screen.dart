import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class AddRevenueScreen extends StatefulWidget {
  const AddRevenueScreen({super.key});

  @override
  State<AddRevenueScreen> createState() => _AddRevenueScreenState();
}

class _AddRevenueScreenState extends State<AddRevenueScreen> {
  String? _selectedCategory;
  final List<String> _revenueCategories = ['Room Sales', 'Food & Beverage', 'Event Booking', 'Other'];
  final TextEditingController _dateController = TextEditingController();

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey800,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: Container(
                        padding: const EdgeInsets.all(32.0),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFormHeader(),
                            const SizedBox(height: 32),
                            _buildRevenueForm(),
                            const SizedBox(height: 32),
                            _buildActionButtons(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 1200;
    final isMediumScreen = screenWidth < 1600;
    
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          // Logo section - 20% of screen width
          SizedBox(
            width: screenWidth * 0.2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.customGrey800,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.home, color: AppColors.customOrange, size: 20),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    'Cashier',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 18 : (isMediumScreen ? 20 : 24),
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: AppColors.customGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 14),
                ),
              ],
            ),
          ),
          
          // Action buttons section - 60% of screen width
          Expanded(
            child: isSmallScreen 
              ? _buildCompactActionButtonsRow() 
              : _buildActionButtonsRow(screenWidth, isMediumScreen),
          ),
          
          // User info section - 20% of screen width
          SizedBox(
            width: screenWidth * 0.2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: isSmallScreen ? 28 : (isMediumScreen ? 32 : 36),
                  height: isSmallScreen ? 28 : (isMediumScreen ? 32 : 36),
                  // decoration: BoxDecoration(
                  //   color: AppColors.customGrey100,
                  //   borderRadius: BorderRadius.circular(8),
                  //   border: Border.all(color: AppColors.customGrey300, width: 1),
                  // ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.notifications,
                          color: AppColors.black,
                          size: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
                        ),
                      ),
                      // Notification badge
                      Positioned(
                        top: isSmallScreen ? 5 : (isMediumScreen ? 6 : 7),
                        right: isSmallScreen ? 5 : (isMediumScreen ? 6 : 7),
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
                const SizedBox(width: 8),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Jonh Wick',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: isSmallScreen ? 11 : (isMediumScreen ? 12 : 14),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Cashier',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 9 : (isMediumScreen ? 10 : 12),
                          color: AppColors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtonsRow(double screenWidth, bool isMediumScreen) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: _buildResponsiveActionButton('Attendance', Icons.person, AppColors.customIndigoBlue, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Revenue', Icons.attach_money, AppColors.customBlue, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Expenses', Icons.money_off, AppColors.customOrange, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Invoice History', Icons.history, AppColors.customViolet, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue, isMediumScreen)),
        Flexible(child: _buildResponsiveActionButton('Tables', Icons.table_restaurant, AppColors.customBlue, isMediumScreen)),
      ],
    );
  }

  Widget _buildResponsiveActionButton(String label, IconData icon, Color color, bool isMediumScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: SizedBox(
        width: isMediumScreen ? 110 : 130, // Fixed width for all buttons
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(icon, size: isMediumScreen ? 14 : 16),
          label: Text(
            label,
            style: TextStyle(fontSize: isMediumScreen ? 10 : 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: isMediumScreen ? 8 : 12,
              vertical: isMediumScreen ? 8 : 12,
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
    );
  }

  Widget _buildCompactActionButtonsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCompactActionButton('Attendance', Icons.person, AppColors.customIndigoBlue),
          _buildCompactActionButton('Revenue', Icons.attach_money, AppColors.customBlue),
          _buildCompactActionButton('Expenses', Icons.money_off, AppColors.customOrange),
          _buildCompactActionButton('Invoice History', Icons.history, AppColors.customViolet),
          _buildCompactActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue),
          _buildCompactActionButton('Tables', Icons.table_restaurant, AppColors.customBlue),
        ],
      ),
    );
  }

  Widget _buildCompactActionButton(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.0), // Reduced padding
      child: SizedBox(
        width: 90, // Reduced width to fit more buttons
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), // Reduced padding
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 11), // Slightly smaller icon
              const SizedBox(width: 3), // Reduced spacing
              Flexible(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 8), // Smaller text
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 16),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
  
  Widget _buildFormHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Add Revenue', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  Widget _buildRevenueForm() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 900;
    final isMediumScreen = screenWidth < 1200;
    
    if (isSmallScreen) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildDateField('Date', 'YYYY-MM-DD')),
              const SizedBox(width: 16),
              Expanded(child: _buildDropdownField('Revenue Category')),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildTextField('Remark')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField('Amount')),
            ],
          ),
        ],
      );
    } else if (isMediumScreen) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildDateField('Date', 'YYYY-MM-DD')),
              const SizedBox(width: 20),
              Expanded(child: _buildDropdownField('Revenue Category')),
              const SizedBox(width: 20),
              Expanded(child: _buildTextField('Remark')),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(flex: 1, child: _buildTextField('Amount')),
              const Expanded(flex: 2, child: SizedBox()), // Empty space
            ],
          ),
        ],
      );
    }
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildDateField('Date', 'YYYY-MM-DD')),
        const SizedBox(width: 24),
        Expanded(child: _buildDropdownField('Revenue Category')),
        const SizedBox(width: 24),
        Expanded(child: _buildTextField('Remark')),
        const SizedBox(width: 24),
        Expanded(child: _buildTextField('Amount')),
      ],
    );
  }

  Widget _buildDateField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          controller: _dateController,
          readOnly: true,
          onTap: () => _selectDate(context),
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppColors.customGrey100,
            suffixIcon: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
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
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedCategory,
          items: _revenueCategories.map((String category) {
            return DropdownMenuItem<String>(value: category, child: Text(category));
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedCategory = newValue;
            });
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.customGrey100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.customGrey100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildActionButtons() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    
    if (isSmallScreen) {
      return Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                // Save revenue logic here
                Navigator.of(context).pop();
              },
              icon: Image.asset('assets/icons/checkMark.png', color: AppColors.white, width: 18),
              label: const Text('Save'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customBlue,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.cancel),
              label: const Text('Cancel'),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.customOrange,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      );
    }
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.cancel),
          label: const Text('Cancel'),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.customOrange,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton.icon(
          onPressed: () {
            // Save revenue logic here
            Navigator.of(context).pop();
          },
          icon: Image.asset('assets/icons/checkMark.png', color: AppColors.white, width: 18),
          label: const Text('Save'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.customBlue,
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