import 'package:flutter/material.dart';

class CropAdvisoryPage extends StatelessWidget {
  const CropAdvisoryPage({super.key});

  final List<Map<String, String>> _advisories = const [
    {
      'crop': 'Beans',
      'phase': 'Growth Phase',
      'status': 'Optimal Growth',
      'risk': 'Low Risk',
      'advice':
          'Weather conditions in Musanze are optimal for nitrogen fixation. No pests detected on outer leaves.',
    },
    {
      'crop': 'Maize',
      'phase': 'Tasseling Phase',
      'status': 'Moisture Warning',
      'risk': 'Moderate Risk',
      'advice':
          'Delay fertilization for 48 hours to prevent nutrient runoff from high soil moisture following rain.',
    },
    {
      'crop': 'Irish Potatoes',
      'phase': 'Bulking Phase',
      'status': 'Late Blight Alert',
      'risk': 'Severe Risk',
      'advice':
          'Late Blight warning active in neighboring Nyabihu sector. Apply certified fungicide immediately.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Crop Growth Advisories')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _advisories.length,
        itemBuilder: (context, index) {
          final item = _advisories[index];
          final isSevere = item['risk']!.contains('Severe');

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item['crop']!,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E5631),
                        ),
                      ),
                      Chip(
                        backgroundColor: isSevere
                            ? Colors.red.shade100
                            : const Color(0xFF1E5631).withValues(alpha: 0.1),
                        label: Text(
                          item['risk']!,
                          style: TextStyle(
                            color: isSevere
                                ? Colors.red.shade800
                                : const Color(0xFF1E5631),
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Phase: ${item['phase']} • Status: ${item['status']}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['advice']!,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
