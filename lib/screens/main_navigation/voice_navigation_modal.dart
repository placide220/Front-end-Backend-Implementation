import 'package:flutter/material.dart';
import '../../../core/services/audio_service.dart';

class VoiceNavigationModal extends StatefulWidget {
  const VoiceNavigationModal({super.key});

  @override
  State<VoiceNavigationModal> createState() => _VoiceNavigationModalState();
}

class _VoiceNavigationModalState extends State<VoiceNavigationModal>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  String _spokenText = 'Listening... (Ubwumvi bw’ijwi...)';

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _simulateCommand(String text) {
    setState(() {
      _spokenText = text;
    });

    AudioService().speakKinyarwandaPrompt(
      context: context,
      text: 'Isubiza ry’ijwi: "$text"',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF1E5631),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: const Text('Voice Assistant Mode'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              AnimatedBuilder(
                animation: _animController,
                builder: (context, child) {
                  return Container(
                    padding: EdgeInsets.all(24 + (_animController.value * 12)),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: 0.15 + (_animController.value * 0.1),
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.mic_rounded,
                      size: 72,
                      color: Colors.white,
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              Text(
                _spokenText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Speak clearly in Kinyarwanda or English',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const Spacer(),
              Text(
                'TRY SAYING / VUGA UTl:',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: const Color(0xFFADF4A0),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  ActionChip(
                    label: const Text('"Utegeye imvura ryari?"'),
                    onPressed: () => _simulateCommand('Weather forecast query'),
                  ),
                  ActionChip(
                    label: const Text('"Imbona nkubone z\'uburiganya"'),
                    onPressed: () =>
                        _simulateCommand('Check local scam alerts'),
                  ),
                  ActionChip(
                    label: const Text('"Vugana n\'umuyobozi wa Koperative"'),
                    onPressed: () =>
                        _simulateCommand('Contact cooperative leader'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
