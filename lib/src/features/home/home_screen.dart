import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StoreEZ'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, User!',
              style: Theme.of(context).textTheme.displayLarge,
            ).animate().fadeIn(duration: 600.ms, curve: Curves.easeOut),
            const SizedBox(height: 8),
            Text(
              'What would you like to store today?',
              style: Theme.of(context).textTheme.bodyMedium,
            ).animate().fadeIn(delay: 200.ms, duration: 600.ms, curve: Curves.easeOut),
            const SizedBox(height: 24),
            ServiceSelectionCard(
              title: 'Luggage',
              description: 'Short-term storage for your bags & suitcases.',
              icon: Icons.luggage,
              onTap: () => context.go('/book-luggage'),
            )
                .animate()
                .fadeIn(delay: 400.ms, duration: 600.ms, curve: Curves.easeOut)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOut),
            const SizedBox(height: 16),
            ServiceSelectionCard(
              title: 'Personal',
              description: 'Store personal items in a secure locker.',
              icon: Icons.person,
              onTap: () => context.go('/book-personal'),
            )
                .animate()
                .fadeIn(delay: 600.ms, duration: 600.ms, curve: Curves.easeOut)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOut),
            const SizedBox(height: 16),
            ServiceSelectionCard(
              title: 'Business',
              description: 'Flexible storage solutions for your business needs.',
              icon: Icons.business,
              onTap: () => context.go('/book-business'),
            )
                .animate()
                .fadeIn(delay: 800.ms, duration: 600.ms, curve: Curves.easeOut)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOut),
            const SizedBox(height: 24),
            Text(
              'Active Booking',
              style: Theme.of(context).textTheme.titleLarge,
            )
                .animate()
                .fadeIn(delay: 1000.ms, duration: 600.ms, curve: Curves.easeOut),
            const SizedBox(height: 16),
            // Placeholder for active booking summary
            const Center(
              child: Text('No active bookings yet.'),
            )
                .animate()
                .fadeIn(delay: 1200.ms, duration: 600.ms, curve: Curves.easeOut),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/chatbot'),
        child: const Icon(Icons.chat_bubble_outline),
      )
          .animate()
          .scale(delay: 1400.ms, duration: 400.ms, curve: Curves.easeOutBack),
    );
  }
}

class ServiceSelectionCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback? onTap;

  const ServiceSelectionCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 40, color: Theme.of(context).primaryColor),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(description, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
