import 'package:flutter/material.dart';

class WellBeingCheckInPage extends StatefulWidget {
  const WellBeingCheckInPage({super.key});

  @override
  State<WellBeingCheckInPage> createState() => _WellBeingCheckInPageState();
}

class _WellBeingCheckInPageState extends State<WellBeingCheckInPage> {
  int _selectedMood = 3; // 1 = Stressed, 5 = Excellent
  final _notesController = TextEditingController();

  final List<Map<String, dynamic>> _moods = const [
    {
      'score': 1,
      'label': 'Stressed',
      'icon': Icons.sentiment_very_dissatisfied,
    },
    {'score': 2, 'label': 'Anxious', 'icon': Icons.sentiment_dissatisfied},
    {'score': 3, 'label': 'Okay', 'icon': Icons.sentiment_neutral},
    {'score': 4, 'label': 'Hopeful', 'icon': Icons.sentiment_satisfied},
    {'score': 5, 'label': 'Confident', 'icon': Icons.sentiment_very_satisfied},
  ];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _submitCheckIn() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Well-being check-in saved. Thank you for prioritizing your health!',
        ),
        backgroundColor: Color(0xFF1E5631),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Farmer Well-Being Check-in')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'How are you feeling today?\nUramutse ute uyu munsi?',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E5631),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Farming can be challenging. AgroSafe supports your mental health and well-being.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _moods.map((m) {
                final isSelected = _selectedMood == m['score'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMood = m['score'] as int;
                    });
                  },
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF1E5631)
                              : Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          m['icon'] as IconData,
                          color: isSelected
                              ? Colors.white
                              : Colors.grey.shade700,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        m['label'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected
                              ? const Color(0xFF1E5631)
                              : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),
            TextFormField(
              controller: _notesController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Notes or concerns (Optional)',
                hintText: 'Share any harvest stress or workload concerns...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submitCheckIn,
              child: const Text('Save Well-Being Check-in'),
            ),
          ],
        ),
      ),
    );
  }
}
