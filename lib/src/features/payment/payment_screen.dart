import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPaymentMethod = 'UPI';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select a Payment Method', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildPaymentMethodSelector(
              title: 'UPI',
              icon: Icons.payment,
              isSelected: _selectedPaymentMethod == 'UPI',
              onTap: () => setState(() => _selectedPaymentMethod = 'UPI'),
            ),
            _buildPaymentMethodSelector(
              title: 'Credit/Debit Card',
              icon: Icons.credit_card,
              isSelected: _selectedPaymentMethod == 'Card',
              onTap: () => setState(() => _selectedPaymentMethod = 'Card'),
            ),
            _buildPaymentMethodSelector(
              title: 'Wallet',
              icon: Icons.account_balance_wallet,
              isSelected: _selectedPaymentMethod == 'Wallet',
              onTap: () => setState(() => _selectedPaymentMethod = 'Wallet'),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Pay Now'),
                onPressed: () {
                  context.go('/booking-status');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodSelector({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: isSelected ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: isSelected
            ? BorderSide(color: Theme.of(context).primaryColor, width: 2)
            : BorderSide.none,
      ),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        trailing: isSelected ? const Icon(Icons.check_circle, color: Colors.green) : null,
        onTap: onTap,
      ),
    );
  }
}
