import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookingStatusScreen extends StatefulWidget {
  const BookingStatusScreen({super.key});

  @override
  State<BookingStatusScreen> createState() => _BookingStatusScreenState();
}

class _BookingStatusScreenState extends State<BookingStatusScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Status')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Your booking is confirmed!', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 24),
            Stepper(
              currentStep: _currentStep,
              onStepTapped: (step) => setState(() => _currentStep = step),
              controlsBuilder: (context, details) => const SizedBox.shrink(),
              steps: const [
                Step(
                  title: Text('Booked'),
                  content: Text('Your booking has been confirmed.'),
                  isActive: true,
                ),
                Step(
                  title: Text('In Storage'),
                  content: Text('Your items are safely in storage.'),
                  isActive: true,
                ),
                Step(
                  title: Text('Ready for Pickup'),
                  content: Text('Your items are ready for pickup.'),
                  isActive: false,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text('Show this QR code at the storage location', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(Icons.qr_code_2, size: 150, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              child: const Text('Back to Home'),
              onPressed: () {
                context.go('/home');
              },
            ),
          ],
        ),
      ),
    );
  }
}
