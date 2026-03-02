import 'package:flutter/material.dart';
import 'package:hotel_management_system/features/master/widget/master_bottom_nav_bar.dart';
import 'package:hotel_management_system/features/master/widget/master_screen_header.dart';
import 'package:hotel_management_system/utils/appColors.dart';

// Data models for the hierarchical table
class PayrollChildEntry {
  final String date;
  final String role;
  final String wageRate;
  final String timeCard;
  final double estimatedWages;
  PayrollChildEntry({required this.date, required this.role, required this.wageRate, required this.timeCard, required this.estimatedWages});
}

class PayrollParentEntry {
  final String id;
  final String name;
  final String timeCardSummary;
  final double totalEstimatedWages;
  final List<PayrollChildEntry> children;
  bool isExpanded;

  PayrollParentEntry({
    required this.id,
    required this.name,
    required this.timeCardSummary,
    required this.totalEstimatedWages,
    required this.children,
    this.isExpanded = false,
  });
}

class PayrollManagementScreen extends StatefulWidget {
  const PayrollManagementScreen({super.key});

  @override
  State<PayrollManagementScreen> createState() => _PayrollManagementScreenState();
}

class _PayrollManagementScreenState extends State<PayrollManagementScreen> {
  // Sample data for the table
  final List<PayrollParentEntry> _payrollData = [
    PayrollParentEntry(
      id: 'JD',
      name: 'John D Samuel',
      timeCardSummary: '7 Time card',
      totalEstimatedWages: 723.20,
      isExpanded: true,
      children: [
        PayrollChildEntry(date: 'Thu May 1', role: 'Line Cook', wageRate: '\$15.00/hr', timeCard: '11:15am-5:04pm', estimatedWages: 87.20),
        PayrollChildEntry(date: 'Thu May 2', role: 'Line Cook', wageRate: '\$15.00/hr', timeCard: '11:15am-5:04pm', estimatedWages: 87.20),
        PayrollChildEntry(date: 'Thu May 3', role: 'Line Cook', wageRate: '\$15.00/hr', timeCard: '11:15am-5:04pm', estimatedWages: 87.20),
        PayrollChildEntry(date: 'Thu May 4', role: 'Line Cook', wageRate: '\$15.00/hr', timeCard: '11:15am-5:04pm', estimatedWages: 87.20),
        PayrollChildEntry(date: 'Thu May 5', role: 'Line Cook', wageRate: '\$15.00/hr', timeCard: '11:15am-5:04pm', estimatedWages: 87.20),
      ],
    ),
    PayrollParentEntry(
      id: 'MS',
      name: 'Maria Santos',
      timeCardSummary: '5 Time card',
      totalEstimatedWages: 520.75,
      children: [
        PayrollChildEntry(date: 'Mon May 1', role: 'Server', wageRate: '\$12.50/hr', timeCard: '10:00am-6:00pm', estimatedWages: 100.00),
        PayrollChildEntry(date: 'Wed May 3', role: 'Server', wageRate: '\$12.50/hr', timeCard: '10:00am-6:00pm', estimatedWages: 100.00),
        PayrollChildEntry(date: 'Fri May 5', role: 'Server', wageRate: '\$12.50/hr', timeCard: '10:00am-6:00pm', estimatedWages: 100.00),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            const MasterScreenHeader(
              title: 'Payroll Management',
              iconAssetPath: 'assets/icons/finance.png',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _buildContentArea(),
              ),
            ),
            const MasterBottomNavBar(activeItem: 'Finance'),
            const SizedBox(height: 16),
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
          _buildContentHeader(),
          const SizedBox(height: 24),
          _buildFilterBar(),
          const SizedBox(height: 24),
          Expanded(child: _buildPayrollTable()),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Payroll List', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Row(
          children: [
            ElevatedButton(
              onPressed: (){}, 
              child: const Text('CSV'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.grey, 
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: (){}, 
              child: const Text('Excel'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.grey, 
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/salary-configuration');
              },
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Salary Configuration'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.customBrightBlue,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: TextField(
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Date Range',
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
              ),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: (){
            setState(() {
              for (var entry in _payrollData) {
                entry.isExpanded = !entry.isExpanded;
              }
            });
          }, 
          child: const Text('Expand All'), 
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.grey, 
            foregroundColor: AppColors.white, 
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const Spacer(flex: 3),
        const Text('Rows per page:'),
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
            items: <String>['10', '25', '50'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (_) {},
          ),
        ),
      ],
    );
  }

  /// Get responsive column widths based on screen size
  Map<String, double> _getColumnWidths(double screenWidth) {
    // Define percentage-based widths for different screen sizes
    final bool isLargeScreen = screenWidth > 1400;
    final bool isMediumScreen = screenWidth > 1000 && screenWidth <= 1400;
    
    if (isLargeScreen) {
      // Large screens 
      return {
        'Date': screenWidth * 0.08,                
        'Role': screenWidth * 0.08,             
        'Wage rate': screenWidth * 0.06,          
        'Time card': screenWidth * 0.10,           
        'Actual hours': screenWidth * 0.07,     
        'Actual vs scheduled': screenWidth * 0.08,  
        'Total paid Hours': screenWidth * 0.08,    
        'Regular': screenWidth * 0.06,            
        'Unpaid Breaks': screenWidth * 0.07,      
        'OT hours': screenWidth * 0.06,            
        'Spread of Hours': screenWidth * 0.08,     
        'Split shifts': screenWidth * 0.06,        
        'Estimated wages': screenWidth * 0.08,    
        '': screenWidth * 0.04,                   
      };
    } else if (isMediumScreen) {
      // Medium screens 
      return {
        'Date': screenWidth * 0.09,                
        'Role': screenWidth * 0.08,               
        'Wage rate': screenWidth * 0.07,          
        'Time card': screenWidth * 0.10,          
        'Actual hours': screenWidth * 0.07,        
        'Actual vs scheduled': screenWidth * 0.08,  
        'Total paid Hours': screenWidth * 0.08,     
        'Regular': screenWidth * 0.06,          
        'Unpaid Breaks': screenWidth * 0.07,     
        'OT hours': screenWidth * 0.06,          
        'Spread of Hours': screenWidth * 0.07,  
        'Split shifts': screenWidth * 0.06,         
        'Estimated wages': screenWidth * 0.08,      
        '': screenWidth * 0.05,                    
      };
    } else {
      // Small screens 
      return {
        'Date': screenWidth * 0.10,                
        'Role': screenWidth * 0.09,               
        'Wage rate': screenWidth * 0.08,           
        'Time card': screenWidth * 0.11,          
        'Actual hours': screenWidth * 0.08,        
        'Actual vs scheduled': screenWidth * 0.08, 
        'Total paid Hours': screenWidth * 0.08,    
        'Regular': screenWidth * 0.06,             
        'Unpaid Breaks': screenWidth * 0.07,       
        'OT hours': screenWidth * 0.06,           
        'Spread of Hours': screenWidth * 0.06,     
        'Split shifts': screenWidth * 0.06,     
        'Estimated wages': screenWidth * 0.08,    
        '': screenWidth * 0.05,                    
      };
    }
  }

  Widget _buildPayrollTable() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Get available width from constraints
        final double availableWidth = constraints.maxWidth;
        final Map<String, double> columnWidths = _getColumnWidths(availableWidth);
        
        // Calculate total required width for all columns
        final double totalRequiredWidth = columnWidths.values.reduce((a, b) => a + b) + 40; // +40 for expand icon
        
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            // Use the larger of available width or required width to ensure proper horizontal scrolling
            width: totalRequiredWidth > availableWidth ? totalRequiredWidth : availableWidth,
            child: Column(
              children: [
                _buildTableHeader(columnWidths),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: _payrollData
                          .map((entry) => _buildParentRow(entry, columnWidths))
                          .toList(),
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
      fontSize: 11,
    );
    
    return Container(
      height: 56,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: AppColors.customGrey800,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8), 
          topRight: Radius.circular(8)
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            alignment: Alignment.center,
            child: const Icon(Icons.expand_more, size: 16, color: AppColors.white),
          ),
          ...columnWidths.entries.map((entry) {
            final isLast = entry.key == columnWidths.keys.last;
            final isActionColumn = entry.key == '';
            
            return Container(
              width: entry.value,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              alignment: isActionColumn ? Alignment.center : Alignment.centerLeft,
              decoration: BoxDecoration(
                border: isLast ? null : Border(
                  right: BorderSide(color: AppColors.white.withOpacity(0.2))
                ),
              ),
              child: isActionColumn ? 
                const Icon(Icons.more_horiz, size: 16, color: AppColors.white) :
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.key, 
                        style: headerStyle,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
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
        ],
      ),
    );
  }

  Widget _buildParentRow(PayrollParentEntry entry, Map<String, double> columnWidths) {
    const parentStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 12);
    
    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => entry.isExpanded = !entry.isExpanded),
          child: Container(
            height: 52,
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.customGrey300))
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        entry.isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right, 
                        size: 16
                      ),
                      Text(entry.id, style: parentStyle),
                    ],
                  ),
                ),
                _buildCell(entry.name, columnWidths['Date']!, style: parentStyle),
                _buildCell('', columnWidths['Role']!),
                _buildCell('', columnWidths['Wage rate']!),
                _buildCell(entry.timeCardSummary, columnWidths['Time card']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Actual hours']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Actual vs scheduled']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Total paid Hours']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Regular']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Unpaid Breaks']!, style: parentStyle),
                _buildCell('0.00', columnWidths['OT hours']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Spread of Hours']!, style: parentStyle),
                _buildCell('0.00', columnWidths['Split shifts']!, style: parentStyle),
                _buildCell(
                  '\$${entry.totalEstimatedWages.toStringAsFixed(2)}', 
                  columnWidths['Estimated wages']!, 
                  style: parentStyle
                ),
                Container(
                  width: columnWidths['']!,
                  alignment: Alignment.center,
                  child: const Icon(Icons.more_vert, size: 16),
                ),
              ],
            ),
          ),
        ),
        if (entry.isExpanded)
          ...entry.children.map((child) => _buildChildRow(child, columnWidths)).toList(),
      ],
    );
  }

  Widget _buildChildRow(PayrollChildEntry child, Map<String, double> columnWidths) {
    const childStyle = TextStyle(fontSize: 11);
    
    return Container(
      height: 48,
      decoration: const BoxDecoration(
        color: AppColors.customGrey100,
        border: Border(bottom: BorderSide(color: AppColors.customGrey300)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 40),
          _buildCell(child.date, columnWidths['Date']!, style: childStyle),
          _buildCell(child.role, columnWidths['Role']!, style: childStyle),
          _buildCell(child.wageRate, columnWidths['Wage rate']!, style: childStyle),
          _buildCell(child.timeCard, columnWidths['Time card']!, style: childStyle),
          _buildCell('8.00', columnWidths['Actual hours']!, style: childStyle),
          _buildCell('0.00', columnWidths['Actual vs scheduled']!, style: childStyle),
          _buildCell('8.00', columnWidths['Total paid Hours']!, style: childStyle),
          _buildCell('8.00', columnWidths['Regular']!, style: childStyle),
          _buildCell('0.50', columnWidths['Unpaid Breaks']!, style: childStyle),
          _buildCell('0.00', columnWidths['OT hours']!, style: childStyle),
          _buildCell('0.00', columnWidths['Spread of Hours']!, style: childStyle),
          _buildCell('0.00', columnWidths['Split shifts']!, style: childStyle),
          _buildCell(
            '\$${child.estimatedWages.toStringAsFixed(2)}', 
            columnWidths['Estimated wages']!, 
            style: childStyle
          ),
          SizedBox(width: columnWidths['']!),
        ],
      ),
    );
  }

  Widget _buildCell(String text, double width, {TextStyle? style}) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: style ?? const TextStyle(fontSize: 11),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }
}