import 'package:flutter/material.dart';

class AskAnExpertPage extends StatelessWidget {
  const AskAnExpertPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Ask an Agronomist Expert')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E5631).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF1E5631)),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFF1E5631),
                    child: Icon(Icons.school, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Live Agronomist Consultation',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E5631),
                          ),
                        ),
                        Text(
                          'Dr. Emmanuel Nkurunziza • Senior Soil Agronomist',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'UPCOMING LIVE SESSIONS',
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
                  Icons.video_call_outlined,
                  color: Color(0xFF1E5631),
                  size: 32,
                ),
                title: const Text(
                  'Pest Control in Maize Fields',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Today • 14:00 AM • Eng. Alice Mutoni'),
                trailing: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Remind Me'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.video_call_outlined,
                  color: Color(0xFF1E5631),
                  size: 32,
                ),
                title: const Text(
                  'Irrigation Subsidies & Grants',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Tomorrow • 10:00 AM • John Karangwa'),
                trailing: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Remind Me'),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'RECORDED LIBRARY',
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
                    title: Text('Post-Harvest Handling & Drying Tips'),
                    subtitle: Text('Eng. Alice Mutoni • 18 mins'),
                    leading: Icon(
                      Icons.play_circle_fill_rounded,
                      color: Color(0xFF1E5631),
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    title: Text('Organic Fertilizer Preparation'),
                    subtitle: Text('John Karangwa • 24 mins'),
                    leading: Icon(
                      Icons.play_circle_fill_rounded,
                      color: Color(0xFF1E5631),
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
