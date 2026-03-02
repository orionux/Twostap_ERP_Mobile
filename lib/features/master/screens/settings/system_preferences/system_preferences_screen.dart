import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class SystemPreferencesScreen extends StatefulWidget {
  const SystemPreferencesScreen({super.key});

  @override
  State<SystemPreferencesScreen> createState() => _SystemPreferencesScreenState();
}

class _SystemPreferencesScreenState extends State<SystemPreferencesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'System Preferences',
              iconAssetPath: 'assets/icons/settings.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            const MasterBottomNavBar(activeItem: 'Settings'),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildContentArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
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
      child: ListView(
        children: [
          _buildPreferenceItem('Invoice Branding', onTap: () {
            Navigator.pushNamed(context, '/invoice-branding');
          }),
          _buildPreferenceItem('Default Tax Profiles', onTap: () {
            Navigator.pushNamed(context, '/default-tax-profiles');
          }),
          _buildPreferenceItem('Number Format Setup', onTap: () {
            Navigator.pushNamed(context, '/number-format-setup');
          }),
          _buildPreferenceItem('Notification Templates', onTap: () {
            Navigator.pushNamed(context, '/template-list');
          }),
        ],
      ),
    );
  }

  Widget _buildPreferenceItem(String title, {VoidCallback? onTap}) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap, // Use the callback here
            borderRadius: BorderRadius.circular(8.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.customGrey800,
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.grey),
                ],
              ),
            ),
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}