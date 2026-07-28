import 'package:flutter/material.dart';

class WeatherForecastDetailPage extends StatelessWidget {
  const WeatherForecastDetailPage({super.key});

  final List<Map<String, dynamic>> _forecastDays = const [
    {
      'day': 'Today (Mon)',
      'temp': '24°C',
      'condition': 'Partly Cloudy',
      'icon': Icons.wb_cloudy_rounded,
      'rainProb': '20%',
      'advice': 'Good for land preparation.',
    },
    {
      'day': 'Tuesday',
      'temp': '22°C',
      'condition': 'Overcast',
      'icon': Icons.cloud_rounded,
      'rainProb': '45%',
      'advice': 'Soil moisture increasing.',
    },
    {
      'day': 'Wednesday',
      'temp': '19°C',
      'condition': 'Heavy Rain',
      'icon': Icons.thunderstorm_rounded,
      'rainProb': '90%',
      'advice': 'Do not spray chemicals or plant.',
    },
    {
      'day': 'Thursday',
      'temp': '21°C',
      'condition': 'Light Drizzle',
      'icon': Icons.grain_rounded,
      'rainProb': '35%',
      'advice': 'Soil absorbing moisture.',
    },
    {
      'day': 'Friday',
      'temp': '25°C',
      'condition': 'Optimal Sun',
      'icon': Icons.wb_sunny_rounded,
      'rainProb': '10%',
      'advice': 'BEST DAY TO PLANT BEANS!',
    },
    {
      'day': 'Saturday',
      'temp': '26°C',
      'condition': 'Clear Skies',
      'icon': Icons.wb_sunny_outlined,
      'rainProb': '0%',
      'advice': 'Excellent germination condition.',
    },
    {
      'day': 'Sunday',
      'temp': '24°C',
      'condition': 'Mild Sun',
      'icon': Icons.wb_cloudy_outlined,
      'rainProb': '15%',
      'advice': 'Monitor early seedling shoots.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('7-Day Weather Forecast')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E5631), Color(0xFF4C9A2A)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Musanze District • Northern Province',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'GPS Local Station Intelligence',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Humidity: 78%',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Wind: 12 km/h NW',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '7-DAY DETAILED FORECAST',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _forecastDays.length,
              itemBuilder: (context, index) {
                final item = _forecastDays[index];
                final isOptimal = item['day'].toString().contains('Friday');

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: isOptimal
                      ? const Color(0xFFADF4A0).withValues(alpha: 0.25)
                      : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: isOptimal
                        ? const BorderSide(color: Color(0xFF1E5631), width: 2)
                        : BorderSide.none,
                  ),
                  child: ListTile(
                    leading: Icon(
                      item['icon'] as IconData,
                      color: const Color(0xFF1E5631),
                      size: 32,
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item['day'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          item['temp'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E5631),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item['condition']} • Rain: ${item['rainProb']}',
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item['advice'] as String,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E5631),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
