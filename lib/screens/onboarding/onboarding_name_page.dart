import 'package:flutter/material.dart';
import 'onboarding_farm_page.dart';

class OnboardingNamePage extends StatefulWidget {
  const OnboardingNamePage({super.key});

  @override
  State<OnboardingNamePage> createState() => _OnboardingNamePageState();
}

class _OnboardingNamePageState extends State<OnboardingNamePage> {
  final _nameController = TextEditingController(text: 'Claudine Uwimana');
  final _phoneController = TextEditingController(text: '+250 788 123 456');

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('AgroSafe Setup (2/4)')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LinearProgressIndicator(
                value: 0.50,
                color: Color(0xFF1E5631),
                backgroundColor: Color(0xFFE5E2E1),
              ),
              const SizedBox(height: 32),
              const Icon(
                Icons.person_outline_rounded,
                size: 64,
                color: Color(0xFF1E5631),
              ),
              const SizedBox(height: 16),
              Text(
                'What is your name?\nUgushaka ko tukuhamagara nde?',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E5631),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This helps your cooperative identify your farm reports correctly.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 28),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Izina ryawe / Full Name',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Telefone / Phone Number',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E5631).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.family_restroom_rounded,
                      color: Color(0xFF1E5631),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Intergenerational Setup: Family members can manage reports together.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OnboardingFarmPage(
                        farmerName: _nameController.text.trim(),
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
