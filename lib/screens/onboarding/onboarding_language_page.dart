import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/services/audio_service.dart';
import '../../features/settings_profile/presentation/cubit/settings_cubit.dart';
import 'onboarding_name_page.dart';

class OnboardingLanguagePage extends StatefulWidget {
  const OnboardingLanguagePage({super.key});

  @override
  State<OnboardingLanguagePage> createState() => _OnboardingLanguagePageState();
}

class _OnboardingLanguagePageState extends State<OnboardingLanguagePage> {
  String _selectedLanguage = 'rw';
  bool _isPlayingAudio = false;

  void _playAudioPrompt() {
    setState(() => _isPlayingAudio = true);
    final promptText = _selectedLanguage == 'rw'
        ? 'Muraho! Hitamo ururimi ushaka gukoresha muri AgroSafe.'
        : 'Welcome! Select your preferred language in AgroSafe.';

    AudioService().speakKinyarwandaPrompt(
      context: context,
      text: promptText,
      onComplete: () {
        if (mounted) setState(() => _isPlayingAudio = false);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('AgroSafe Setup (1/4)')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LinearProgressIndicator(
                value: 0.25,
                color: Color(0xFF1E5631),
                backgroundColor: Color(0xFFE5E2E1),
              ),
              const SizedBox(height: 32),
              const Icon(
                Icons.language_rounded,
                size: 64,
                color: Color(0xFF1E5631),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose your language.\nHitamo ururimi ushaka gukoresha.',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E5631),
                ),
              ),
              const SizedBox(height: 24),
              // One-tap Kinyarwanda Audio Assistant Banner
              GestureDetector(
                onTap: _playAudioPrompt,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4C9A2A).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF4C9A2A)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _isPlayingAudio
                            ? Icons.graphic_eq_rounded
                            : Icons.volume_up_rounded,
                        color: const Color(0xFF1E5631),
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kanda hano wumve amabwiriza',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E5631),
                              ),
                            ),
                            Text(
                              'Tap to listen to voice instructions',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: _selectedLanguage == 'rw' ? 4 : 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: _selectedLanguage == 'rw'
                        ? const Color(0xFF1E5631)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ListTile(
                  title: const Text(
                    'Kinyarwanda (Ururimi rw’Igihugu)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: _selectedLanguage == 'rw'
                      ? const Icon(Icons.check_circle, color: Color(0xFF1E5631))
                      : null,
                  onTap: () {
                    setState(() => _selectedLanguage = 'rw');
                    context.read<SettingsCubit>().setLanguageCode('rw');
                  },
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: _selectedLanguage == 'en' ? 4 : 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: _selectedLanguage == 'en'
                        ? const Color(0xFF1E5631)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ListTile(
                  title: const Text(
                    'English (English Language)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: _selectedLanguage == 'en'
                      ? const Icon(Icons.check_circle, color: Color(0xFF1E5631))
                      : null,
                  onTap: () {
                    setState(() => _selectedLanguage = 'en');
                    context.read<SettingsCubit>().setLanguageCode('en');
                  },
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const OnboardingNamePage(),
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
