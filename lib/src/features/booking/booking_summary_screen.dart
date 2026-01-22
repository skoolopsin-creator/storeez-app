import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/features/booking/booking_model.dart';

class BookingSummaryScreen extends StatelessWidget {
  final BookingModel? booking;

  const BookingSummaryScreen({super.key, this.booking});

  @override
  Widget build(BuildContext context) {
    final bags = booking?.bags ?? 0;
    final days = booking?.days ?? 0;
    final storageFee = bags * days * 5; // Assuming $5 per bag per day
    final serviceFee = 5.0;
    final total = storageFee + serviceFee;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Summary')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryCard(
              context,
              title: 'Storage Details',
              children: [
                _buildDetailRow(context, 'Type', 'Luggage'),
                _buildDetailRow(context, 'Items', '$bags bags'),
                _buildDetailRow(context, 'Duration', '$days days'),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              context,
              title: 'Location',
              children: [
                Text('StoreEZ - Grand Central', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text('123 Main St, Anytown, USA', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              context,
              title: 'Price Breakdown',
              children: [
                _buildDetailRow(context, 'Storage Fee ($bags bags x $days days)', '\$${storageFee.toStringAsFixed(2)}'),
                _buildDetailRow(context, 'Service Fee', '\$${serviceFee.toStringAsFixed(2)}'),
                const Divider(),
                _buildDetailRow(context, 'Total', '\$${total.toStringAsFixed(2)}', isTotal: true),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Proceed to Payment'),
                onPressed: () {
                  context.go('/payment');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, {required String title, required List<Widget> children}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: isTotal
                ? Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
                : Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
