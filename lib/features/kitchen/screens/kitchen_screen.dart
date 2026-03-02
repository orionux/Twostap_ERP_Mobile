import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class KitchenScreen extends StatefulWidget {
  const KitchenScreen({super.key});

  @override
  State<KitchenScreen> createState() => _KitchenScreenState();
}

class _KitchenScreenState extends State<KitchenScreen> {
  String _selectedFilter = 'Table';

  final List<Map<String, dynamic>> _kitchenTickets = [
    {
      'ticketNumber': '02',
      'customerName': 'Watson Joyce',
      'orderNumber': '# 890',
      'orderType': 'Dine In',
      'status': 'In Process',
      'statusColor': AppColors.customOrange,
      'time': '4:45 PM',
      'cashier': 'Dianne Athukorala',
      'waiter': 'John Smath',
      'table': '04',
      'items': [
        {'name': 'Scrambled eggs with toast', 'qty': '01', 'status': 'done'},
        {'name': 'Smoked Salmon Bagel', 'qty': '01', 'status': 'done'},
        {'name': 'Belgian Wifles', 'qty': '01', 'status': 'cancelled'},
        {'name': 'Classi Lemonade', 'qty': '01', 'status': 'pending'},
      ],
    },
    {
      'ticketNumber': '03',
      'customerName': 'Watson Joyce',
      'orderNumber': '# 890',
      'orderType': 'Dine In',
      'status': 'Delayed',
      'statusColor': AppColors.customRed,
      'time': '4:45 PM',
      'cashier': 'Dianne Athukorala',
      'waiter': 'John Smath',
      'table': '04',
      'items': [
        {'name': 'Scrambled eggs with toast', 'qty': '01', 'status': 'done'},
        {'name': 'Smoked Salmon Bagel', 'qty': '01', 'status': 'cancelled'},
        {'name': 'Belgian Wifles', 'qty': '01', 'status': 'pending'},
        {'name': 'Classi Lemonade', 'qty': '01', 'status': 'pending'},
      ],
    },
    {
      'ticketNumber': '05',
      'customerName': 'Watson Joyce',
      'orderNumber': '# 890',
      'orderType': 'Dine In',
      'status': 'In Process',
      'statusColor': AppColors.customOrange,
      'time': '4:45 PM',
      'cashier': 'Dianne Athukorala',
      'waiter': 'John Smath',
      'table': '04',
      'items': [
        {'name': 'Scrambled eggs with toast', 'qty': '01', 'status': 'pending'},
        {'name': 'Smoked Salmon Bagel', 'qty': '01', 'status': 'pending'},
        {'name': 'Belgian Wifles', 'qty': '01', 'status': 'pending'},
        {'name': 'Classi Lemonade', 'qty': '01', 'status': 'pending'},
      ],
    },
     {
      'ticketNumber': '06',
      'customerName': 'Watson Joyce',
      'orderNumber': '# 890',
      'orderType': 'Take Away',
      'status': 'In Process',
      'statusColor': AppColors.customOrange,
      'time': '4:45 PM',
      'cashier': 'Dianne Athukorala',
      'waiter': 'John Smath',
      'table': 'N/A',
      'items': [
        {'name': 'Scrambled eggs with toast', 'qty': '01', 'status': 'pending'},
        {'name': 'Smoked Salmon Bagel', 'qty': '01', 'status': 'pending'},
        {'name': 'Belgian Wifles', 'qty': '01', 'status': 'pending'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: AppColors.customGrey800,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildContentHeader(),
                      const SizedBox(height: 20),
                      _buildFilterBar(),
                      const SizedBox(height: 20),
                      Expanded(child: _buildTicketList()),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.customGrey900,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.home, color: AppColors.customOrange, size: 20),
              ),
              const SizedBox(width: 12),
              const Text('Cashier', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Jonh Wick', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Cashier', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                ],
              ),
              const SizedBox(width: 12),
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.customGrey300,
                ),
                child: const Icon(Icons.person),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContentHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Kitchen Order Tickets',
          style: TextStyle(color: AppColors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        InkWell(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.customGrey400),
            ),
            child: const Icon(Icons.close, color: AppColors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return Row(
      children: [
        _buildFilterChipWithIcon('Take Away', 'assets/icons/takeaway.png', 7),
        _buildFilterChipWithIcon('Table', 'assets/icons/chair.png', 5),
        _buildFilterChipWithIcon('Delivery', 'assets/icons/delivery.png', 3),
        _buildFilterChipWithIcon('Room', 'assets/icons/home.png', 2),
        _buildFilterChipWithIcon('Completed', 'assets/icons/home.png', 2),
      ],
    );
  }

  Widget _buildFilterChipWithIcon(String label, String iconPath, int count) {
    final bool isSelected = _selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _selectedFilter = label;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? AppColors.customOrange : AppColors.customGrey400.withOpacity(0.5),
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        child: Row(
          children: [
            Image.asset(
              iconPath,
              color: AppColors.white,
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 8),
            Text(label),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.black : AppColors.customGreen,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(color: isSelected ? AppColors.customGreen : AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketList() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: _kitchenTickets.length,
      itemBuilder: (context, index) {
        final ticket = _kitchenTickets[index];
        return _buildTicketCard(ticket);
      },
    );
  }

  Widget _buildTicketCard(Map<String, dynamic> ticket) {
    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('TK ${ticket['ticketNumber']}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Spacer(),
              Text('${ticket['customerName']} ${ticket['orderNumber']}', style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (ticket['statusColor'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  ticket['status'],
                  style: TextStyle(color: ticket['statusColor'], fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
              const Spacer(),
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.customOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  ticket['time'],
                  style: const TextStyle(color: AppColors.customOrange, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('${ticket['orderType']} | Cashier: ${ticket['cashier']} | Waiter: ${ticket['waiter']}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text('Table No: ${ticket['table']}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Items', style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.bold)),
              Text('Qty', style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: (ticket['items'] as List).length,
              itemBuilder: (context, index) {
                final item = (ticket['items'] as List)[index];
                return _buildItemRow(item);
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.customGrey300,
                    foregroundColor: AppColors.customGrey800,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero, 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 4, 
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFA726), AppColors.customOrange],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon(Icons.check_circle, size: 16, color: AppColors.white),
                          SizedBox(width: 8),
                          Text(
                            'Order Complete',
                            style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildItemRow(Map<String, dynamic> item) {
    Icon icon;
    Color color;

    switch (item['status']) {
      case 'done':
        icon = const Icon(Icons.check_circle, color: AppColors.customGreen, size: 20);
        color = Colors.black;
        break;
      case 'cancelled':
        icon = const Icon(Icons.cancel, color: AppColors.customRed, size: 20);
        color = Colors.grey;
        break;
      default: // pending
        icon = const Icon(Icons.radio_button_unchecked, color: AppColors.grey, size: 20);
        color = Colors.black;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              item['name'],
              style: TextStyle(
                color: color,
                decoration: item['status'] == 'cancelled' ? TextDecoration.lineThrough : TextDecoration.none,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(item['qty'], style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}