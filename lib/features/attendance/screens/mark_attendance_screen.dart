import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      resizeToAvoidBottomInset: true, // Important for keyboard handling
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 24.0,
                    right: 24.0,
                    top: 24.0,
                    bottom: 24.0 + MediaQuery.of(context).viewInsets.bottom * 0.1,
                  ),
                  child: _buildAttendanceForm(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final bool isLargeScreen = screenWidth > 1400;
        final bool isMediumScreen = screenWidth > 1000 && screenWidth <= 1400;
        final bool isSmallScreen = screenWidth <= 800;

        return Container(
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: _buildResponsiveHeader(screenWidth, isLargeScreen, isMediumScreen, isSmallScreen),
        );
      },
    );
  }

  Widget _buildResponsiveHeader(double screenWidth, bool isLargeScreen, bool isMediumScreen, bool isSmallScreen) {
    if (isSmallScreen) {
      // Small screens - stack vertically
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBrandSection(),
              _buildProfileSection(),
            ],
          ),
          const SizedBox(height: 12),
          _buildActionButtonsWrapped(),
        ],
      );
    } else if (isMediumScreen) {
      // Medium screens - compact layout
      return Row(
        children: [
          _buildBrandSection(),
          const SizedBox(width: 16),
          Expanded(
            child: _buildActionButtonsScrollable(),
          ),
          const SizedBox(width: 16),
          _buildProfileSection(),
        ],
      );
    } else {
      // Large screens - full layout
      return Row(
        children: [
          _buildBrandSection(),
          const Spacer(flex: 1),
          Expanded(
            flex: 4,
            child: _buildActionButtonsRow(),
          ),
          const Spacer(flex: 1),
          _buildProfileSection(),
        ],
      );
    }
  }

  Widget _buildBrandSection() {
    return Row(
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
        const Text('Cashier', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            color: AppColors.customGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 12),
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('John Wick', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            Text('Cashier', style: TextStyle(fontSize: 11, color: AppColors.grey)),
          ],
        ),
        const SizedBox(width: 8),
        // const CircleAvatar(
        //   radius: 18, 
        //   backgroundImage: AssetImage('assets/images/profilePicture.png')
        // ),
      ],
    );
  }

  Widget _buildActionButtonsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(child: _buildActionButton('Attendance', Icons.person, AppColors.customIndigoBlue)),
        const SizedBox(width: 4),
        Expanded(child: _buildActionButton('Revenue', Icons.attach_money, AppColors.customBlue)),
        const SizedBox(width: 4),
        Expanded(child: _buildActionButton('Expenses', Icons.money_off, AppColors.customOrange)),
        const SizedBox(width: 4),
        Expanded(child: _buildActionButton('Invoice History', Icons.history, AppColors.customViolet)),
        const SizedBox(width: 4),
        // Expanded(child: _buildActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue)),
        // const SizedBox(width: 4),
        Expanded(child: _buildActionButton('Tables', Icons.table_restaurant, AppColors.customBlue)),
      ],
    );
  }

  Widget _buildActionButtonsScrollable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildActionButton('Attendance', Icons.person, AppColors.customIndigoBlue),
          const SizedBox(width: 6),
          _buildActionButton('Revenue', Icons.attach_money, AppColors.customBlue),
          const SizedBox(width: 6),
          _buildActionButton('Expenses', Icons.money_off, AppColors.customOrange),
          const SizedBox(width: 6),
          _buildActionButton('Invoice History', Icons.history, AppColors.customViolet),
          const SizedBox(width: 6),
          // _buildActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue),
          // const SizedBox(width: 6),
          _buildActionButton('Tables', Icons.table_restaurant, AppColors.customBlue),
        ],
      ),
    );
  }

  Widget _buildActionButtonsWrapped() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        _buildActionButton('Attendance', Icons.person, AppColors.customIndigoBlue),
        _buildActionButton('Revenue', Icons.attach_money, AppColors.customBlue),
        _buildActionButton('Expenses', Icons.money_off, AppColors.customOrange),
        _buildActionButton('Invoice History', Icons.history, AppColors.customViolet),
        // _buildActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue),
        _buildActionButton('Tables', Icons.table_restaurant, AppColors.customBlue),
      ],
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine button size based on available space
        bool isCompact = constraints.maxWidth < 120;
        
        return ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(icon, size: isCompact ? 14 : 16),
          label: Text(
            label,
            style: TextStyle(fontSize: isCompact ? 11 : 12),
            overflow: TextOverflow.ellipsis,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 8 : 12, 
              vertical: isCompact ? 8 : 10
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            minimumSize: Size(isCompact ? 80 : 100, isCompact ? 32 : 36),
          ),
        );
      },
    );
  }

  Widget _buildAttendanceForm() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;
        final double maxFormWidth = availableWidth > 1100 ? 1100 : availableWidth * 0.9;
        final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
        final bool keyboardVisible = keyboardHeight > 0;
        
        return ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxFormWidth),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(availableWidth > 600 ? 32.0 : 24.0),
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
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildFormHeader(),
                SizedBox(height: keyboardVisible ? 24 : (availableWidth > 600 ? 64 : 32)),
                _buildIdInputField(availableWidth),
                SizedBox(height: keyboardVisible ? 24 : (availableWidth > 600 ? 64 : 32)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFormHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Attendance', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  Widget _buildIdInputField(double screenWidth) {
    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final bool keyboardVisible = keyboardHeight > 0;
    
    // Responsive input field width
    double inputWidth;
    if (screenWidth > 800) {
      inputWidth = 350;
    } else if (screenWidth > 600) {
      inputWidth = screenWidth * 0.6;
    } else {
      inputWidth = screenWidth * 0.8;
    }

    // Ensure minimum width when keyboard is visible
    if (keyboardVisible && inputWidth < 280) {
      inputWidth = 280;
    }

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: screenWidth > 600 ? inputWidth : screenWidth * 0.9,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: TextFormField(
                textInputAction: TextInputAction.go,
                onFieldSubmitted: (value) {
                  Navigator.pushNamed(context, '/attendance-details');
                },
                decoration: InputDecoration(
                  hintText: 'Enter Your ID',
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16, 
                    vertical: keyboardVisible ? 12 : 16
                  ),
                  border: OutlineInputBorder(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                    borderSide: BorderSide(color: AppColors.customGrey800, width: 2),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                FocusScope.of(context).unfocus(); // Hide keyboard
                Navigator.pushNamed(context, '/attendance-details');
              },
              child: Container(
                width: keyboardVisible ? 48 : 56,
                height: keyboardVisible ? 48 : 56,
                decoration: const BoxDecoration(
                  color: AppColors.customGrey900,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                ),
                child: Icon(
                  Icons.arrow_forward, 
                  color: Colors.white,
                  size: keyboardVisible ? 20 : 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}