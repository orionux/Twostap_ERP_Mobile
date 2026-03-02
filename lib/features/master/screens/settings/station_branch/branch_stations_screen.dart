import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class BranchStationsScreen extends StatefulWidget {
  const BranchStationsScreen({super.key});

  @override
  State<BranchStationsScreen> createState() => _BranchStationsScreenState();
}

class _BranchStationsScreenState extends State<BranchStationsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // Add a listener to rebuild the widget when the tab changes to update button text
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.removeListener(() {});
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Branch & Stations Management',
              iconAssetPath: 'assets/icons/settings.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            // Only show bottom nav bar when Branches tab is selected
            // if (_tabController.index == 0) ...[
            //   const MasterBottomNavBar(activeItem: 'Settings'),
            //   const SizedBox(height: 16),
            // ],
            if (_tabController.index == 0 || _tabController.index == 1) ...[
              const MasterBottomNavBar(activeItem: 'Settings'),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildContentArea() {
    return Container(
      padding: const EdgeInsets.all(24.0),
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
        children: [
          _buildTabsAndButton(),
          const SizedBox(height: 24),
          _buildFilterBar(),
          const SizedBox(height: 24),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildBranchesTable(), // View for the "Branches" tab
                _buildStationsTable(), // View for the "Stations" tab
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabsAndButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: _tabController.index == 0 ? AppColors.customOrange : AppColors.customGrey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => _tabController.animateTo(0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    child: Text(
                      'Branches',
                      style: TextStyle(
                        color: _tabController.index == 0 ? AppColors.white : AppColors.customGrey800,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: _tabController.index == 1 ? AppColors.customOrange : AppColors.customGrey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => _tabController.animateTo(1),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    child: Text(
                      'Stations',
                      style: TextStyle(
                        color: _tabController.index == 1 ? AppColors.white : AppColors.customGrey800,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {
            if (_tabController.index == 0) {
              Navigator.pushNamed(context, '/add-branch');
            } else {
              Navigator.pushNamed(context, '/add-station');
            }
          },
          icon: const Icon(Icons.add, size: 16),
          label: Text(_tabController.index == 0 ? 'Add Branch' : 'Add Station'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.customBrightBlue,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final bool isLargeScreen = screenWidth > 1000;
        final bool isMediumScreen = screenWidth > 700 && screenWidth <= 1000;
        
        if (isLargeScreen) {
          // Large screens - single row
          return Row(
            children: [
              Expanded(flex: 4, child: _buildSearchField()),
              const SizedBox(width: 16),
              Expanded(flex: 4, child: _buildDateRangeField()),
              const Spacer(flex: 3),
              _buildRowsPerPageSelector(),
            ],
          );
        } else if (isMediumScreen) {
          // Medium screens 
          return Row(
            children: [
              Expanded(flex: 5, child: _buildSearchField()),
              const SizedBox(width: 12),
              Expanded(flex: 5, child: _buildDateRangeField()),
              const Spacer(flex: 2),
              _buildRowsPerPageSelector(),
            ],
          );
        } else {
          // Small screens 
          return Column(
            children: [
              Row(
                children: [
                  Expanded(flex: 7, child: _buildSearchField()),
                  const Spacer(flex: 1),
                  _buildRowsPerPageSelector(),
                ],
              ),
              const SizedBox(height: 16),
              _buildDateRangeField(),
            ],
          );
        }
      },
    );
  }

  Widget _buildSearchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildDateRangeField() {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Date Range',
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildRowsPerPageSelector() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Rows per page:', style: TextStyle(fontSize: 12)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.customGrey300),
          ),
          child: DropdownButton<String>(
            value: '10',
            underline: const SizedBox(),
            style: const TextStyle(fontSize: 12),
            items: <String>['10', '25', '50'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (_) {},
          ),
        ),
      ],
    );
  }

  /// Get responsive column widths for branches table
  Map<String, double> _getBranchColumnWidths(double screenWidth) {
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      return {
        'Branch ID': screenWidth * 0.15,       
        'Branch Name': screenWidth * 0.25,      
        'Address': screenWidth * 0.35,         
        'No. of Stations': screenWidth * 0.15, 
        'Status': screenWidth * 0.10,           
      };
    } else if (isMediumScreen) {
      return {
        'Branch ID': screenWidth * 0.16,      
        'Branch Name': screenWidth * 0.24,    
        'Address': screenWidth * 0.32,          
        'No. of Stations': screenWidth * 0.16, 
        'Status': screenWidth * 0.12,          
      };
    } else {
      return {
        'Branch ID': screenWidth * 0.18,     
        'Branch Name': screenWidth * 0.22,    
        'Address': screenWidth * 0.30,         
        'No. of Stations': screenWidth * 0.18,  
        'Status': screenWidth * 0.12,           
      };
    }
  }

  /// Get responsive column widths for stations table
  Map<String, double> _getStationColumnWidths(double screenWidth) {
    final bool isLargeScreen = screenWidth > 1200;
    final bool isMediumScreen = screenWidth > 800 && screenWidth <= 1200;
    
    if (isLargeScreen) {
      return {
        'Station ID': screenWidth * 0.15,      
        'Station Name': screenWidth * 0.20,    
        'Branch': screenWidth * 0.30,          
        'Assigned User': screenWidth * 0.22,   
        'Status': screenWidth * 0.13,           
      };
    } else if (isMediumScreen) {
      return {
        'Station ID': screenWidth * 0.16,       
        'Station Name': screenWidth * 0.20,   
        'Branch': screenWidth * 0.28,         
        'Assigned User': screenWidth * 0.22,    
        'Status': screenWidth * 0.14,         
      };
    } else {
      return {
        'Station ID': screenWidth * 0.18,       
        'Station Name': screenWidth * 0.20,     
        'Branch': screenWidth * 0.26,          
        'Assigned User': screenWidth * 0.22,    
        'Status': screenWidth * 0.14,          
      };
    }
  }

  Widget _buildBranchesTable() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;
        final Map<String, double> columnWidths = _getBranchColumnWidths(availableWidth);
        
        // Calculate total required width for horizontal scrolling
        final double totalRequiredWidth = columnWidths.values.reduce((a, b) => a + b);
        
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: totalRequiredWidth > availableWidth ? totalRequiredWidth : availableWidth,
            child: Column(
              children: [
                _buildTableHeader(columnWidths),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(
                        2, // Example rows
                        (index) => _buildBranchTableRow(columnWidths, index),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStationsTable() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;
        final Map<String, double> columnWidths = _getStationColumnWidths(availableWidth);
        
        // Calculate total required width for horizontal scrolling
        final double totalRequiredWidth = columnWidths.values.reduce((a, b) => a + b);
        
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: totalRequiredWidth > availableWidth ? totalRequiredWidth : availableWidth,
            child: Column(
              children: [
                _buildTableHeader(columnWidths),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(
                        2, // Example rows
                        (index) => _buildStationTableRow(columnWidths, index),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTableHeader(Map<String, double> columnWidths) {
    const headerStyle = TextStyle(
      fontWeight: FontWeight.bold, 
      color: AppColors.white,
      fontSize: 12,
    );
    
    return Container(
      clipBehavior: Clip.antiAlias,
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
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
                const SizedBox(width: 4),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_drop_up, size: 10, color: AppColors.white),
                    Icon(Icons.arrow_drop_down, size: 10, color: AppColors.white),
                  ],
                )
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBranchTableRow(Map<String, double> columnWidths, int index) {
    // Sample branch data
    final List<Map<String, String>> sampleData = [
      {
        'Branch ID': 'BR001',
        'Branch Name': 'Colombo City Branch',
        'Address': '123 Main Street, Colombo 01, Sri Lanka',
        'No. of Stations': '8',
        'Status': 'Active',
      },
      {
        'Branch ID': 'BR002',
        'Branch Name': 'Kandy Central Branch',
        'Address': '456 Peradeniya Road, Kandy, Sri Lanka',
        'No. of Stations': '5',
        'Status': 'Active',
      },
    ];

    final rowData = sampleData[index % sampleData.length];
    
    return Container(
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
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 11,
                color: cellColor ?? Colors.black87,
                fontWeight: cellColor != null ? FontWeight.w600 : FontWeight.normal,
                // fontStyle: cellData.toLowerCase() == 'inactive' ? FontStyle.italic : FontStyle.normal,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStationTableRow(Map<String, double> columnWidths, int index) {
    // Sample station data
    final List<Map<String, String>> sampleData = [
      {
        'Station ID': 'ST001',
        'Station Name': 'POS-1',
        'Branch': 'Colombo City Branch',
        'Assigned User': 'Kasun Perera',
        'Status': 'Active',
      },
      {
        'Station ID': 'ST002',
        'Station Name': 'POS-2',
        'Branch': 'Colombo City Branch',
        'Assigned User': 'Nimal Silva',
        'Status': 'Active',
      },
    ];

    final rowData = sampleData[index % sampleData.length];
    
    return Container(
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
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              cellData,
              style: TextStyle(
                fontSize: 11,
                color: cellColor ?? Colors.black87,
                fontWeight: cellColor != null ? FontWeight.w600 : FontWeight.normal,
                fontStyle: (cellData.toLowerCase() == 'inactive' || cellData.toLowerCase() == 'unassigned') 
                    ? FontStyle.italic 
                    : FontStyle.normal,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          );
        }).toList(),
      ),
    );
  }
}