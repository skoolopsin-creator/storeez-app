import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/features/booking/booking_model.dart';

class LuggageStorageScreen extends StatefulWidget {
  const LuggageStorageScreen({super.key});

  @override
  State<LuggageStorageScreen> createState() => _LuggageStorageScreenState();
}

class _LuggageStorageScreenState extends State<LuggageStorageScreen> {
  int _bagCount = 1;
  DateTimeRange? _selectedDateRange;

  void _selectDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      initialDateRange: _selectedDateRange,
    );
    if (picked != null) {
      setState(() {
        _selectedDateRange = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Luggage Storage')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bag selection
            Text('How many bags?', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => setState(() => _bagCount = _bagCount > 1 ? _bagCount - 1 : 1),
                ),
                Text('$_bagCount', style: Theme.of(context).textTheme.displayLarge),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => setState(() => _bagCount++),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Date range selection
            Text('Select storage duration', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_today),
              label: Text(_selectedDateRange == null
                  ? 'Select Dates'
                  : '${_selectedDateRange!.start.toLocal().toString().split(' ')[0]} - ${_selectedDateRange!.end.toLocal().toString().split(' ')[0]}'),
              onPressed: _selectDateRange,
            ),
            const Spacer(),
            // CTA
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Find a Nearby Location'),
                onPressed: () {
                  if (_selectedDateRange != null) {
                    final booking = BookingModel(
                      bags: _bagCount,
                      days: _selectedDateRange!.duration.inDays,
                    );
                    context.go('/nearby-locations', extra: booking);
                  } else {
                    // Show an error or prompt to select dates
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please select a date range.')),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
