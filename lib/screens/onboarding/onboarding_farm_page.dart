import 'package:flutter/material.dart';
import 'onboarding_accessibility_page.dart';

class OnboardingFarmPage extends StatefulWidget {
  final String farmerName;

  const OnboardingFarmPage({super.key, required this.farmerName});

  @override
  State<OnboardingFarmPage> createState() => _OnboardingFarmPageState();
}

class _OnboardingFarmPageState extends State<OnboardingFarmPage> {
  String _selectedDistrict = 'Musanze District (Northern Province)';
  final List<String> _selectedCrops = ['Beans', 'Irish Potatoes'];

  final List<String> _districts = [
    'Musanze District (Northern Province)',
    'Nyabihu District (Western Province)',
    'Burera District (Northern Province)',
    'Rubavu District (Western Province)',
    'Nyamagabe District (Southern Province)',
    'Bugesera District (Eastern Province)',
  ];

  final List<String> _availableCrops = [
    'Beans',
    'Irish Potatoes',
    'Maize',
    'Coffee',
    'Tea',
    'Cassava',
    'Banana',
    'Vegetables',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('AgroSafe Setup (3/4)')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LinearProgressIndicator(
                value: 0.75,
                color: Color(0xFF1E5631),
                backgroundColor: Color(0xFFE5E2E1),
              ),
              const SizedBox(height: 24),
              const Icon(
                Icons.eco_outlined,
                size: 56,
                color: Color(0xFF1E5631),
              ),
              const SizedBox(height: 12),
              Text(
                'Tell us about your farm.\nBwira AgroSafe iby’umulima wanyu.',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E5631),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Provides localized weather, pest alerts, and planting advice.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: _selectedDistrict,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Akarere / District Location',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                items: _districts
                    .map(
                      (d) => DropdownMenuItem(
                        value: d,
                        child: Text(
                          d,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedDistrict = val);
                },
              ),
              const SizedBox(height: 20),
              Text(
                'Ibishingiye ku bihingwa / Select Crops:',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableCrops.map((crop) {
                  final isSelected = _selectedCrops.contains(crop);
                  return FilterChip(
                    label: Text(crop),
                    selected: isSelected,
                    selectedColor: const Color(0xFF1E5631),
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedCrops.add(crop);
                        } else {
                          _selectedCrops.remove(crop);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OnboardingAccessibilityPage(
                        farmerName: widget.farmerName,
                        district: _selectedDistrict,
                      ),
                    ),
                  );
                },
                child: const Text('Komeza / Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
