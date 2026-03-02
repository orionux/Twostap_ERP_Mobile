import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class InvoiceHistoryScreen extends StatefulWidget {
  const InvoiceHistoryScreen({super.key});

  @override
  State<InvoiceHistoryScreen> createState() => _InvoiceHistoryScreenState();
}

class _InvoiceHistoryScreenState extends State<InvoiceHistoryScreen> {
  // Dummy data to populate the table
  final List<Map<String, dynamic>> _invoices = List.generate(8, (index) {
    return {
      'orderNo': 'INV25012545',
      'customer': 'Customer here',
      'total': 0.0,
      'cash': 0.0,
      'card': 0.0,
      'credit': 0.0,
      'online': 0.0,
      'cheque': 0.0,
      'status': 'Complete',
      'isExpanded': index == 1, 
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.customGrey100,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFormHeader(),
                      const Divider(height: 32, color: AppColors.customGrey300),
                      _buildFilterBar(),
                      const SizedBox(height: 24),
                      Expanded(
                        child: _buildResponsiveTable(),
                      ),
                      const SizedBox(height: 16),
                      _buildPagination(),
                    ],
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
                          Icons.notifications_outlined,
                          color: AppColors.customGrey800,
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
        Flexible(child: _buildResponsiveActionButton('Attendance', Icons.person, AppColors.customIndigoBlue, isMediumScreen, false)),
        Flexible(child: _buildResponsiveActionButton('Revenue', Icons.attach_money, AppColors.customBlue, isMediumScreen, false)),
        Flexible(child: _buildResponsiveActionButton('Expenses', Icons.money_off, AppColors.customOrange, isMediumScreen, false)),
        Flexible(child: _buildResponsiveActionButton('Invoice History', Icons.history, AppColors.customViolet, isMediumScreen, true)),
        Flexible(child: _buildResponsiveActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue, isMediumScreen, false)),
        Flexible(child: _buildResponsiveActionButton('Tables', Icons.table_restaurant, AppColors.customBlue, isMediumScreen, false)),
      ],
    );
  }

  Widget _buildResponsiveActionButton(String label, IconData icon, Color color, bool isMediumScreen, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: SizedBox(
        width: isMediumScreen ? 110 : 130,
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
            backgroundColor: isActive ? color : color,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: isMediumScreen ? 8 : 12,
              vertical: isMediumScreen ? 8 : 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              // side: isActive ? const BorderSide(color: AppColors.customGrey800, width: 2) : BorderSide.none,
            ),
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
          _buildCompactActionButton('Attendance', Icons.person, AppColors.customIndigoBlue, false),
          _buildCompactActionButton('Revenue', Icons.attach_money, AppColors.customBlue, false),
          _buildCompactActionButton('Expenses', Icons.money_off, AppColors.customOrange, false),
          _buildCompactActionButton('Invoice History', Icons.history, AppColors.customViolet, true),
          _buildCompactActionButton('Quick Sells', Icons.flash_on, AppColors.customDeepBlue, false),
          _buildCompactActionButton('Tables', Icons.table_restaurant, AppColors.customBlue, false),
        ],
      ),
    );
  }

  Widget _buildCompactActionButton(String label, IconData icon, Color color, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.0),
      child: SizedBox(
        width: 90,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: isActive ? color : color,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
              // side: isActive ? const BorderSide(color: AppColors.customGrey800, width: 2) : BorderSide.none,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 11),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 8),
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

  Widget _buildHeaderActionButton(String label, IconData icon, Color color, {required bool isActive}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 16),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? color : color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            // side: isActive ? const BorderSide(color: AppColors.customGrey800, width: 2) : BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFormHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Invoice History', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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

  Widget _buildFilterBar() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 800;
    
    if (isSmallScreen) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.customGrey300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.customGrey300),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'Date Range',
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.customGrey300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.customGrey300),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text('Rows per page:'),
              const SizedBox(width: 8),
              SizedBox(
                height: 48,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.customGrey300),
                  ),
                  child: DropdownButton<String>(
                    value: '10',
                    underline: const SizedBox(),
                    items: <String>['10', '25', '50'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (_) {},
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }
    
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 48,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.customGrey300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.customGrey300),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 48,
            child: TextField(
              readOnly: true,
              decoration: InputDecoration(
                hintText: 'Date Range',
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image.asset('assets/icons/calendar.png', width: 20, height: 20),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.customGrey300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.customGrey300),
                ),
              ),
            ),
          ),
        ),
        const Spacer(flex: 6),
        const Text('Rows per page:'),
        const SizedBox(width: 8),
        SizedBox(
          height: 48,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.customGrey300),
            ),
            child: DropdownButton<String>(
              value: '10',
              underline: const SizedBox(),
              items: <String>['10', '25', '50'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (_) {},
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResponsiveTable() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 1000;
    
    if (isSmallScreen) {
      return _buildMobileTable();
    } else {
      return SingleChildScrollView(
        child: _buildDesktopTable(),
      );
    }
  }

  Widget _buildMobileTable() {
    return ListView.builder(
      itemCount: _invoices.length,
      itemBuilder: (context, index) {
        final invoice = _invoices[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {
              setState(() {
                invoice['isExpanded'] = !invoice['isExpanded'];
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              invoice['orderNo'],
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              invoice['customer'],
                              style: const TextStyle(color: AppColors.grey),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.customGreen,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              invoice['status'],
                              style: const TextStyle(color: AppColors.white, fontSize: 12),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${invoice['total'].toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (invoice['isExpanded']) ...[
                    const Divider(height: 24),
                    _buildMobileExpandedContent(invoice),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tap to ${invoice['isExpanded'] ? 'collapse' : 'expand'}',
                        style: const TextStyle(color: AppColors.grey, fontSize: 12),
                      ),
                      Icon(
                        invoice['isExpanded'] ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMobileExpandedContent(Map<String, dynamic> invoice) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Payment Details', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: Text('Cash: \$${invoice['cash'].toStringAsFixed(2)}')),
            Expanded(child: Text('Card: \$${invoice['card'].toStringAsFixed(2)}')),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(child: Text('Credit: \$${invoice['credit'].toStringAsFixed(2)}')),
            Expanded(child: Text('Online: \$${invoice['online'].toStringAsFixed(2)}')),
          ],
        ),
        const SizedBox(height: 4),
        Text('Cheque: \$${invoice['cheque'].toStringAsFixed(2)}'),
        const SizedBox(height: 16),
        const Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildActionIcon('assets/icons/eye.png', AppColors.customGreen),
            const SizedBox(width: 8),
            _buildActionIcon('assets/icons/printer.png', AppColors.customBlue),
            const SizedBox(width: 8),
            _buildActionIcon('assets/icons/delete.png', AppColors.customRed),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopTable() {
    return Column(
      children: [
        _buildTableHeader(),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _invoices.length,
          itemBuilder: (context, index) {
            final invoice = _invoices[index];
            return Column(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      invoice['isExpanded'] = !invoice['isExpanded'];
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: AppColors.customGrey300)),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                          child: Icon(
                            invoice['isExpanded'] ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right,
                            color: AppColors.customGrey800,
                          ),
                        ),
                        Expanded(flex: 2, child: Text(invoice['orderNo'])),
                        Expanded(flex: 2, child: Text(invoice['customer'])),
                        Expanded(flex: 1, child: Text(invoice['total'].toStringAsFixed(2))),
                        Expanded(flex: 2, child: Text(invoice['cash'].toStringAsFixed(2))),
                        Expanded(flex: 2, child: Text(invoice['card'].toStringAsFixed(2))),
                        Expanded(flex: 2, child: Text(invoice['credit'].toStringAsFixed(2))),
                        Expanded(flex: 2, child: Text(invoice['online'].toStringAsFixed(2))),
                        Expanded(flex: 2, child: Text(invoice['cheque'].toStringAsFixed(2))),
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: AppColors.customGreen,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              invoice['status'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (invoice['isExpanded']) _buildExpandedRow(),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    const headerStyle = TextStyle(fontWeight: FontWeight.bold, color: AppColors.white);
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
        children: [
          const SizedBox(width: 56),
          _buildHeaderCell('Order No', 2, headerStyle),
          _buildHeaderCell('Customer', 2, headerStyle),
          _buildHeaderCell('Total', 1, headerStyle),
          _buildHeaderCell('Cash Payment', 2, headerStyle),
          _buildHeaderCell('Card Payment', 2, headerStyle),
          _buildHeaderCell('Credit Payment', 2, headerStyle),
          _buildHeaderCell('Online Payment', 2, headerStyle),
          _buildHeaderCell('Cheque Payment', 2, headerStyle),
          _buildHeaderCell('Status', 2, headerStyle, hasDivider: false),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String title, int flex, TextStyle style, {bool hasDivider = true}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: hasDivider
              ? Border(right: BorderSide(color: AppColors.white.withOpacity(0.2)))
              : null,
        ),
        child: Row(
          children: [
            Flexible(
              child: Text(
                title,
                style: style,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            const Column(
              children: [
                Icon(Icons.arrow_drop_up, size: 14, color: AppColors.white),
                Icon(Icons.arrow_drop_down, size: 14, color: AppColors.white),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedRow() {
    return Container(
      color: AppColors.customGrey100,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 40), // Indent to align with table content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Remarks', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('-'),
                const SizedBox(height: 16),
                const Text('Action', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildActionIcon('assets/icons/eye.png', AppColors.customGreen),
                    const SizedBox(width: 8),
                    _buildActionIcon('assets/icons/printer.png', AppColors.customBlue),
                    const SizedBox(width: 8),
                    _buildActionIcon('assets/icons/delete.png', AppColors.customRed),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(String iconPath, Color color) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Image.asset(iconPath, color: color, width: 20),
      ),
    );
  }

  Widget _buildPagination() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    
    if (isSmallScreen) {
      return Column(
        children: [
          const Text('1-1 of 1', style: TextStyle(color: AppColors.grey)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {},
                splashRadius: 20,
              ),
              const SizedBox(width: 16),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {},
                splashRadius: 20,
              ),
            ],
          ),
        ],
      );
    }
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const Text('1-1 of 1', style: TextStyle(color: AppColors.grey)),
        const SizedBox(width: 16),
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {},
          splashRadius: 20,
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {},
          splashRadius: 20,
        ),
      ],
    );
  }
}