import 'package:flutter/material.dart';

class BusinessInquiryScreen extends StatelessWidget {
  const BusinessInquiryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Business Storage Inquiry')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.business_center,
              size: 80,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 24),
            Text(
              'Tailored solutions for your business.',
              style: Theme.of(context).textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Contact us to learn more about our flexible and secure storage options for your inventory and business needs.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              child: const Text('Contact Us'),
              onPressed: () {
                // TODO: Implement contact action (e.g., launch email or phone)
              },
            ),
          ],
        ),
      ),
    );
  }
}
