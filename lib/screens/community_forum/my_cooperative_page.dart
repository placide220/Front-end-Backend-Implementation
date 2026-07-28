import 'package:flutter/material.dart';

class MyCooperativePage extends StatelessWidget {
  const MyCooperativePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('My Cooperative')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E5631),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Kivu Coffee & Produce Growers',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '142 Active Farmers • Musanze Main Depot',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'COOPERATIVE ANNOUNCEMENTS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.campaign_outlined,
                  color: Color(0xFF1E5631),
                  size: 32,
                ),
                title: const Text(
                  'Fertilizer Distribution Schedule',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Scheduled for next Tuesday at the main depot. Please present cooperative ID.',
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.event_outlined,
                  color: Color(0xFF1E5631),
                  size: 32,
                ),
                title: const Text(
                  'Annual General Assembly',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('May 12, 10:00 AM at Sector Hall.'),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'SEED STOCKS & DEPOT INVENTORY',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: const [
                  ListTile(
                    title: Text('Certified Hybrid Bean Seeds'),
                    trailing: Text(
                      'In Stock (450 kg)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    title: Text('Emamectin Benzoate Bio-Pesticide'),
                    trailing: Text(
                      'Limited (80 L)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
