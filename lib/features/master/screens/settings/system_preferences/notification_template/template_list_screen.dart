import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class TemplateListScreen extends StatefulWidget {
  const TemplateListScreen({super.key});

  @override
  State<TemplateListScreen> createState() => _TemplateListScreenState();
}

class _TemplateListScreenState extends State<TemplateListScreen> {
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
          _buildTemplateTable(),
          const SizedBox(height: 16),
          _buildPagination(),
        ],
      ),
    );
  }

  Widget _buildFormHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Template List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  /// Get responsive column widths based on screen size
  Map<String, double> _getColumnWidths(double screenWidth) {
    final bool isLargeScreen = screenWidth > 1000;
    final bool isMediumScreen = screenWidth > 600 && screenWidth <= 1000;
    
    if (isLargeScreen) {
      // Large screens ]
      return {
        'Template Type': screenWidth * 0.25,     
        'Channel': screenWidth * 0.20,          
        'Message Preview': screenWidth * 0.55,   
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'Template Type': screenWidth * 0.28,    
        'Channel': screenWidth * 0.22,          
        'Message Preview': screenWidth * 0.50,  
      };
    } else {
      // Small screens 
      return {
        'Template Type': screenWidth * 0.30,    
        'Channel': screenWidth * 0.25,         
        'Message Preview': screenWidth * 0.45,   
      };
    }
  }

  Widget _buildTemplateTable() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;
        final Map<String, double> columnWidths = _getColumnWidths(availableWidth);
        
        return Column(
          children: [
            _buildTableHeader(columnWidths),
            ..._buildTableRows(columnWidths),
          ],
        );
      },
    );
  }

  Widget _buildTableHeader(Map<String, double> columnWidths) {
    const headerStyle = TextStyle(
      fontWeight: FontWeight.bold, 
      color: AppColors.white,
      fontSize: 13,
    );
    
    return Container(
      height: 56,
      decoration: const BoxDecoration(
        color: AppColors.customGrey800,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Row(
        children: columnWidths.entries.map((entry) {
          final isLast = entry.key == columnWidths.keys.last;
          return Container(
            width: entry.value,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              border: isLast ? null : Border(
                right: BorderSide(color: AppColors.white.withOpacity(0.2))
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    entry.key, 
                    style: headerStyle,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                const SizedBox(width: 8),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_drop_up, size: 12, color: AppColors.white),
                    Icon(Icons.arrow_drop_down, size: 12, color: AppColors.white),
                  ],
                )
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  List<Widget> _buildTableRows(Map<String, double> columnWidths) {
    // Sample template data
    final List<Map<String, String>> templateData = [
      {
        'Template Type': 'Check-out Reminder',
        'Channel': 'Email / SMS',
        'Message Preview': 'Thank you for staying with us! Check-out time is 11:00 AM.',
      },
      {
        'Template Type': 'Booking Confirmation',
        'Channel': 'Email',
        'Message Preview': 'Your booking for {date} has been confirmed. Reference: {booking_ref}',
      },
    ];

    return templateData.asMap().entries.map((entry) {
      final index = entry.key;
      final rowData = entry.value;
      
      return InkWell(
        onTap: () {
          Navigator.pushNamed(context, '/edit-template');
        },
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.customGrey300)),
            color: index % 2 == 0 ? Colors.transparent : AppColors.customGrey100.withOpacity(0.3),
          ),
          child: Row(
            children: columnWidths.entries.map((entry) {
              final cellData = rowData[entry.key] ?? '';
              Color? cellColor;
              
              return Container(
                width: entry.value,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                alignment: Alignment.centerLeft,
                child: Text(
                  cellData,
                  style: TextStyle(
                    fontSize: 12,
                    color: cellColor ?? Colors.black87,
                    fontWeight: cellColor != null ? FontWeight.w600 : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: entry.key == 'Message Preview' ? 2 : 1,
                ),
              );
            }).toList(),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColors.grey),
          onPressed: () {},
        ),
        const Text('1-5 of 5', style: TextStyle(color: AppColors.grey)),
        IconButton(
          icon: const Icon(Icons.chevron_right, color: AppColors.grey),
          onPressed: () {},
        ),
      ],
    );
  }
}