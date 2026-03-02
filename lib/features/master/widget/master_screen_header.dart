// lib/features/master/widgets/master_screen_header.dart
import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class MasterScreenHeader extends StatelessWidget {
  final String title;
  final String iconAssetPath; 
  final String userName;
  final String userRole;

  const MasterScreenHeader({
    super.key,
    required this.title,
    required this.iconAssetPath, 
    this.userName = 'Jonh Wick',
    this.userRole = 'Cashier',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Image.asset(
                  iconAssetPath, 
                  width: 20,
                  height: 20,
                  color: AppColors.customOrange,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.customGrey800
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Icon(
                Icons.notifications_none_outlined,
                color: AppColors.customGrey800,
                size: 28,
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    userName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.customGrey800
                    ),
                  ),
                  Text(
                    userRole,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.grey
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}