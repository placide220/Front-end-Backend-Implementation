import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/i18n_strings.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/settings_profile/presentation/cubit/settings_cubit.dart';
import '../community_forum/ask_an_expert_page.dart';
import '../community_forum/my_cooperative_page.dart';
import '../community_forum/well_being_check_in_page.dart';
import '../community_forum/women_farmers_circle_page.dart';
import '../crop_incident/crop_advisory_page.dart';
import '../safety_misinformation/check_advice_page.dart';
import '../weather_calendar/weather_forecast_detail_page.dart';
import 'high_contrast_home_view.dart';
import 'voice_navigation_modal.dart';

class HomeHubView extends StatelessWidget {
  final UserEntity user;
  final Function(int) onNavigateTab;

  const HomeHubView({
    super.key,
    required this.user,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final langCode = context.watch<SettingsCubit>().state.settings.languageCode;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(I18nStrings.get('app_name', langCode)),
        actions: [
          IconButton(
            icon: const Icon(Icons.mic_rounded),
            tooltip: 'Voice Assistant Mode',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const VoiceNavigationModal()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.contrast_rounded),
            tooltip: 'High Contrast Mode',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => HighContrastHomeView(
                    onExitHighContrast: () => Navigator.pop(context),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E5631), Color(0xFF4C9A2A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${I18nStrings.get('welcome_title', langCode)}, ${user.fullName}!',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${user.farmLocation} • ${user.role}',
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Actionable Weather Card (Responsive Overflow-Free Header)
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFF4C9A2A), width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.wb_sunny_rounded,
                          color: Colors.amber,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Actionable Planting Guidance',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Chip(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          backgroundColor: const Color(
                            0xFF1E5631,
                          ).withValues(alpha: 0.1),
                          label: const Text(
                            'RECOMMENDED',
                            style: TextStyle(
                              color: Color(0xFF1E5631),
                              fontWeight: FontWeight.bold,
                              fontSize: 9,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Best Day to Plant Beans: Friday, July 25',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E5631),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Heavy rain is expected on Wednesday. Planting on Friday after Wednesday rain ensures soil moisture is optimal for germination.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.4,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const WeatherForecastDetailPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.calendar_today_rounded, size: 18),
                      label: const Text('View 7-Day Forecast Calendar'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Quick Access Modules Grid
            Text(
              '19-SCREEN FRONTEND MODULE DIRECTORY',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _buildQuickCard(
                  context,
                  icon: Icons.calendar_month_rounded,
                  title: '7-Day Forecast',
                  subtitle: 'Weather & Rain',
                  color: const Color(0xFF1E5631),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const WeatherForecastDetailPage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.verified_user_outlined,
                  title: 'Advice Verifier',
                  subtitle: 'Misinformation Check',
                  color: Colors.deepOrange,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const CheckAdvicePage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.grass_rounded,
                  title: 'Crop Advisories',
                  subtitle: 'Growth Phase Tips',
                  color: Colors.amber.shade900,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const CropAdvisoryPage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.female_rounded,
                  title: 'Women Circle',
                  subtitle: 'Support & Workshop',
                  color: Colors.pink.shade700,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const WomenFarmersCirclePage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.storefront_outlined,
                  title: 'My Cooperative',
                  subtitle: 'Kivu Coffee Depot',
                  color: Colors.teal.shade800,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const MyCooperativePage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.school_outlined,
                  title: 'Ask an Expert',
                  subtitle: 'Live Agronomists',
                  color: Colors.indigo.shade800,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const AskAnExpertPage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.psychology_outlined,
                  title: 'Well-Being Check-in',
                  subtitle: 'Mental Health & Stress',
                  color: Colors.purple.shade700,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const WellBeingCheckInPage(),
                      ),
                    );
                  },
                ),
                _buildQuickCard(
                  context,
                  icon: Icons.mic_rounded,
                  title: 'Voice Assistant',
                  subtitle: 'Speech Mode',
                  color: const Color(0xFF1E5631),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const VoiceNavigationModal(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
