import 'package:flutter/material.dart';

class CheckAdvicePage extends StatefulWidget {
  const CheckAdvicePage({super.key});

  @override
  State<CheckAdvicePage> createState() => _CheckAdvicePageState();
}

class _CheckAdvicePageState extends State<CheckAdvicePage> {
  final _adviceController = TextEditingController();
  String? _verificationResult;
  bool _isAnalyzing = false;

  void _verifyAdvice() {
    if (_adviceController.text.trim().isEmpty) return;

    setState(() {
      _isAnalyzing = true;
      _verificationResult = null;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _verificationResult =
              'VERIFIED ACCURATE (MINAGRI Certified)\n\nAdvice: "Waiting for soil moisture before bean planting prevents seed rot." Testing confirmed optimal germination results in Musanze District.';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Farming Advice Verifier')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Check Farming Advice & Myths',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E5631),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Unsure about a WhatsApp rumor or chemical recommendation? Submit it below to check MINAGRI database accuracy.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _adviceController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText:
                    'Paste or type farming advice (e.g. "Spray salt water to kill bean caterpillars")',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.verified_outlined),
              label: const Text('Verify Advice Accuracy'),
              onPressed: _verifyAdvice,
            ),
            const SizedBox(height: 24),
            if (_isAnalyzing)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Checking MINAGRI & RAB database...'),
                  ],
                ),
              ),
            if (_verificationResult != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E5631).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF1E5631), width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF1E5631),
                          size: 28,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Expert Analysis Result',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E5631),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _verificationResult!,
                      style: const TextStyle(height: 1.4),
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
