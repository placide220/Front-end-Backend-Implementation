import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/i18n_strings.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/settings_profile/presentation/cubit/settings_cubit.dart';
import '../community_forum/community_forum_page.dart';
import '../crop_incident/incident_list_page.dart';
import '../safety_misinformation/safety_scam_page.dart';
import '../weather_calendar/weather_calendar_page.dart';
import 'home_hub_view.dart';

class MainNavigationPage extends StatefulWidget {
  final UserEntity user;

  const MainNavigationPage({super.key, required this.user});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final langCode = context.watch<SettingsCubit>().state.settings.languageCode;

    final pages = [
      HomeHubView(user: widget.user, onNavigateTab: _navigateToTab),
      const WeatherCalendarPage(),
      const SafetyScamPage(),
      IncidentListPage(user: widget.user),
      CommunityForumPage(user: widget.user),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(
              Icons.home_rounded,
              color: Color(0xFF1E5631),
            ),
            label: I18nStrings.get('dashboard', langCode),
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(
              Icons.calendar_month_rounded,
              color: Color(0xFF1E5631),
            ),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(
              Icons.shield_rounded,
              color: Color(0xFF1E5631),
            ),
            label: 'Safety',
          ),
          NavigationDestination(
            icon: const Icon(Icons.bug_report_outlined),
            selectedIcon: const Icon(
              Icons.bug_report_rounded,
              color: Color(0xFF1E5631),
            ),
            label: I18nStrings.get('incidents', langCode),
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            selectedIcon: const Icon(
              Icons.groups_rounded,
              color: Color(0xFF1E5631),
            ),
            label: 'Community',
          ),
        ],
      ),
    );
  }
}
