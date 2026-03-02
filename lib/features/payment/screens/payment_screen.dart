import 'package:flutter/material.dart';
import 'package:hotel_management_system/utils/appColors.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _paymentAmount = '';
  String _selectedPaymentMethod = 'Cash';
  bool _isSplitBillVisible = false;

  final List<Map<String, dynamic>> _appliedPayments = [
    {'method': 'Card payment', 'amount': 10000},
    {'method': 'Cash', 'amount': 10000},
  ];

  void _onKeyPress(String value) {
    setState(() {
      if (value == 'Enter') {
        // Handle enter logic
      } else {
        _paymentAmount += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const totalAmount = 3500.00; // Using static amount from UI for now

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Payment', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  _buildCloseIconButton(() => Navigator.of(context).pop()),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: _buildPaymentSummary(totalAmount)),
                    const SizedBox(width: 24),
                    Expanded(flex: 5, child: _buildPaymentInput()),
                  ],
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
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppColors.customGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 14),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 40,
                height: 40,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.notifications_none_outlined,
                      color: AppColors.customGrey800,
                      size: 30,
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                            color: AppColors.customGreen,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.white, width: 1.5)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Jonh Wick', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Cashier', style: TextStyle(color: AppColors.grey, fontSize: 12)),
                ],
              ),
              const SizedBox(width: 12),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary(double totalAmount) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.customGrey100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.customBlueAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Amount', style: TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Rs.${totalAmount.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Payment Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildSummaryInputRow('+ Service Charge (%)', '%'),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildSummaryInputRow('Discount', '%')),
                const SizedBox(width: 16),
                Expanded(child: _buildSummaryInputRow('Discount', 'Rs')),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: _buildSummaryInputRow('Payable Amount', 'Rs')),
                const SizedBox(width: 16),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _isSplitBillVisible = true;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.customGrey800,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                    ),
                    child: const Text('Split'),
                  ),
                ),
              ],
            ),
            if (_isSplitBillVisible) ...[
              const SizedBox(height: 24),
              _buildSplitBillPanel(),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildSplitBillPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.customCream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.customGrey300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Split Bill', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              _buildCloseIconButton(() {
                setState(() {
                  _isSplitBillVisible = false;
                });
              }),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildSummaryInputRow('Payment Amount', 'Rs')),
              const SizedBox(width: 16),
              Expanded(child: _buildSummaryInputRow('Split count', '2')),
            ],
          ),
          const SizedBox(height: 16),
          _buildSplitRow("Split 1"),
          const SizedBox(height: 12),
          _buildSplitRow("Split 2"),
          const Divider(height: 32),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Cash'),
              Text('Rs 10000', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Card'),
              Text('Rs 10000', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSplitRow(String label) {
    return Row(
      children: [
        Expanded(flex: 2, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 40,
            child: TextField(
              decoration: InputDecoration(
                prefixText: "Rs ",
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        _buildSplitPaymentButton('Cash'),
        const SizedBox(width: 4),
        _buildSplitPaymentButton('Card'),
        const SizedBox(width: 4),
        _buildCloseIconButton(() {
          // Add logic to remove this split row
        }),
      ],
    );
  }

  Widget _buildSplitPaymentButton(String method) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.customGrey800,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(method, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _buildCloseIconButton(VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.customGrey400),
        ),
        child: const Icon(Icons.close, size: 16, color: AppColors.customGrey800),
      ),
    );
  }

  Widget _buildSummaryInputRow(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 14)),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: TextField(
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12.0),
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
      ],
    );
  }

  Widget _buildPaymentInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Payment Amount', style: TextStyle(fontSize: 14, color: Colors.black54)),
        const SizedBox(height: 8),
        TextField(
          controller: TextEditingController(text: _paymentAmount),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            prefixText: 'Rs ',
            filled: true,
            fillColor: AppColors.customGrey100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
          readOnly: true,
        ),
        const SizedBox(height: 16),
        _buildAppliedPaymentsList(),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildPaymentMethodButton('Cash'),
            _buildPaymentMethodButton('Card'),
            _buildPaymentMethodButton('Credit'),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildKeypad()),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: Image.asset('assets/icons/printer.png', color: AppColors.customGrey800, width: 20),
                label: const Text('Customer Receipt'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.customGrey300,
                  foregroundColor: AppColors.customGrey800,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.customGreen,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Print Bill'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text('Send Receipt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildReceiptButton('WhatsApp', 'assets/icons/whatsapp.png', AppColors.customGreen),
            _buildReceiptButton('Email', 'assets/icons/email.png', AppColors.customGrey800),
            _buildReceiptButton('SMS', 'assets/icons/sms.png', AppColors.customGrey800),
          ],
        ),
      ],
    );
  }
  
  Widget _buildAppliedPaymentsList() {
    return Column(
      children: _appliedPayments.map((payment) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(payment['method']),
              Row(
                children: [
                  Text(payment['amount'].toString()),
                  const SizedBox(width: 4),
                  const Icon(Icons.close, size: 16, color: Colors.grey),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPaymentMethodButton(String method) {
    bool isSelected = _selectedPaymentMethod == method;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedPaymentMethod = method;
          });
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.customGreen : AppColors.customGrey800,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            method,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildKeypadButton('1'),
                    _buildKeypadButton('2'),
                    _buildKeypadButton('3'),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildKeypadButton('4'),
                    _buildKeypadButton('5'),
                    _buildKeypadButton('6'),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildKeypadButton('7'),
                    _buildKeypadButton('8'),
                    _buildKeypadButton('9'),
                  ],
                ),
              ),
               const SizedBox(height: 4),
               Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildKeypadButton('0'),
                    _buildKeypadButton('00'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          flex: 1,
          child: _buildKeypadButton('Enter'),
        ),
      ],
    );
  }
  
  Widget _buildKeypadButton(String key) {
     return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2.0),
        child: ElevatedButton(
          onPressed: () => _onKeyPress(key),
          style: ElevatedButton.styleFrom(
            backgroundColor: key == 'Enter' ? AppColors.customGrey800.withOpacity(0.8) : AppColors.customGrey300,
            foregroundColor: key == 'Enter' ? AppColors.white : AppColors.customGrey900,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          child: Text(key),
        ),
      ),
    );
  }

  Widget _buildReceiptButton(String label, String iconPath, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: Image.asset(iconPath, width: 20, height: 20, color: AppColors.white),
          label: Text(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
}