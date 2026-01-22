import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PersonalStorageScreen extends StatefulWidget {
  const PersonalStorageScreen({super.key});

  @override
  State<PersonalStorageScreen> createState() => _PersonalStorageScreenState();
}

class _PersonalStorageScreenState extends State<PersonalStorageScreen> {
  String? _selectedBoxSize;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Personal Storage')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select a box size', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: [
                _buildBoxSizeSelector('Small', 'Fits a few books'),
                _buildBoxSizeSelector('Medium', 'Fits a small suitcase'),
                _buildBoxSizeSelector('Large', 'Fits a large suitcase'),
                 _buildBoxSizeSelector('Extra Large', 'Fits a full-size fridge'),
              ],
            ),
            const SizedBox(height: 32),
            Text('Upload photos (optional)', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text('Add Photos'),
              onPressed: () {
                // TODO: Implement image picking
              },
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Find a Nearby Location'),
                onPressed: () {
                  context.go('/nearby-locations');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBoxSizeSelector(String size, String description) {
    final isSelected = _selectedBoxSize == size;
    return ChoiceChip(
      label: Text(size),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() => _selectedBoxSize = size);
        }
      },
    );
  }
}
