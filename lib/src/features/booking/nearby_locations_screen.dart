import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/features/booking/booking_model.dart';

class NearbyLocationsScreen extends StatelessWidget {
  final BookingModel? booking;

  const NearbyLocationsScreen({super.key, this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Locations')),
      body: Column(
        children: [
          Container(
            height: 200,
            color: Colors.grey[300],
            child: const Center(
              child: Icon(
                Icons.map,
                size: 100,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5, // Placeholder for 5 locations
              itemBuilder: (context, index) {
                return LocationCard(
                  name: 'StoreEZ Location ${index + 1}',
                  address: '123 Main St, Anytown, USA',
                  distance: '${(index + 1) * 0.5} km',
                  booking: booking,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LocationCard extends StatelessWidget {
  final String name;
  final String address;
  final String distance;
  final BookingModel? booking;

  const LocationCard({
    super.key,
    required this.name,
    required this.address,
    required this.distance,
    this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(address, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(distance, style: Theme.of(context).textTheme.bodySmall),
                ElevatedButton(
                  child: const Text('Select'),
                  onPressed: () {
                    context.go('/booking-summary', extra: booking);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
