import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/settings_profile/presentation/cubit/settings_cubit.dart';
import '../main_navigation/main_navigation_page.dart';

class OnboardingAccessibilityPage extends StatefulWidget {
  final String farmerName;
  final String district;

  const OnboardingAccessibilityPage({
    super.key,
    required this.farmerName,
    required this.district,
  });

  @override
  State<OnboardingAccessibilityPage> createState() =>
      _OnboardingAccessibilityPageState();
}

class _OnboardingAccessibilityPageState
    extends State<OnboardingAccessibilityPage> {
  bool _enableVoice = true;
  bool _enableHighContrast = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('AgroSafe Setup (4/4)')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LinearProgressIndicator(
                value: 1.0,
                color: Color(0xFF1E5631),
                backgroundColor: Color(0xFFE5E2E1),
              ),
              const SizedBox(height: 24),
              const Icon(
                Icons.accessibility_new_rounded,
                size: 56,
                color: Color(0xFF1E5631),
              ),
              const SizedBox(height: 12),
              Text(
                'Accessibility Preferences\nKunoza imikoreshereze',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E5631),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tailor app navigation to your vision and literacy needs in the field.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              SwitchListTile(
                secondary: const Icon(
                  Icons.volume_up_rounded,
                  color: Color(0xFF1E5631),
                ),
                title: const Text(
                  'Voice Guidance / Ijwi ry’Ibisobanuro',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Hear instructions and alerts spoken aloud in Kinyarwanda.',
                ),
                value: _enableVoice,
                onChanged: (val) {
                  setState(() => _enableVoice = val);
                },
              ),
              const Divider(),
              SwitchListTile(
                secondary: const Icon(
                  Icons.contrast_rounded,
                  color: Color(0xFF1E5631),
                ),
                title: const Text(
                  'High Contrast Mode / Imirasire y’Izuba',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Maximum black/yellow contrast for bright outdoor sunlight.',
                ),
                value: _enableHighContrast,
                onChanged: (val) {
                  setState(() => _enableHighContrast = val);
                  context.read<SettingsCubit>().toggleHighContrast(val);
                },
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  final user = UserEntity(
                    uid: 'farmer_${DateTime.now().millisecondsSinceEpoch}',
                    email: 'claudine@agrosafe.rw',
                    fullName: widget.farmerName.isNotEmpty
                        ? widget.farmerName
                        : 'Claudine Uwimana',
                    role: 'Smallholder Farmer',
                    farmLocation: widget.district,
                  );

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => MainNavigationPage(user: user),
                    ),
                  );
                },
                child: const Text('Rangiza Setup / Complete Setup'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
