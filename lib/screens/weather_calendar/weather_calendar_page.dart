import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../features/weather_calendar/presentation/cubit/advisory_cubit.dart';
import '../../features/weather_calendar/presentation/cubit/advisory_state.dart';

class WeatherCalendarPage extends StatefulWidget {
  const WeatherCalendarPage({super.key});

  @override
  State<WeatherCalendarPage> createState() => _WeatherCalendarPageState();
}

class _WeatherCalendarPageState extends State<WeatherCalendarPage> {
  @override
  void initState() {
    super.initState();
    context.read<AdvisoryCubit>().loadAdvisories();
  }

  Color _getRiskColor(String riskLevel) {
    switch (riskLevel.toLowerCase()) {
      case 'severe':
        return Colors.red.shade800;
      case 'high':
        return Colors.deepOrange;
      case 'moderate':
        return Colors.amber.shade800;
      case 'low':
      default:
        return Colors.green.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Weather & Planting Calendar')),
      body: BlocBuilder<AdvisoryCubit, AdvisoryState>(
        builder: (context, state) {
          if (state is AdvisoryLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AdvisoryError) {
            return Center(child: Text(state.message));
          }

          if (state is AdvisoryLoaded) {
            final advisories = state.filteredAdvisories;
            return Column(
              children: [
                // Category Filter Bar
                Container(
                  color: theme.cardColor,
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children:
                          [
                            'All',
                            'Weather Warning',
                            'Pesticide Safety',
                            'Crop Disease',
                          ].map((category) {
                            final isSelected =
                                state.selectedCategory == category;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: ChoiceChip(
                                label: Text(category),
                                selected: isSelected,
                                selectedColor: const Color(0xFF1E5631),
                                labelStyle: TextStyle(
                                  color: isSelected ? Colors.white : null,
                                  fontWeight: FontWeight.bold,
                                ),
                                onSelected: (selected) {
                                  if (selected) {
                                    context
                                        .read<AdvisoryCubit>()
                                        .filterByCategory(category);
                                  }
                                },
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () =>
                        context.read<AdvisoryCubit>().loadAdvisories(),
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: advisories.length,
                      itemBuilder: (context, index) {
                        final item = advisories[index];
                        final riskColor = _getRiskColor(item.riskLevel);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF1E5631,
                                        ).withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        item.category,
                                        style: const TextStyle(
                                          color: Color(0xFF1E5631),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: riskColor.withValues(
                                          alpha: 0.12,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: riskColor.withValues(
                                            alpha: 0.5,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        'Risk: ${item.riskLevel}',
                                        style: TextStyle(
                                          color: riskColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  item.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.recommendation,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    height: 1.4,
                                    color: theme.textTheme.bodyMedium?.color
                                        ?.withValues(alpha: 0.85),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.timer_outlined,
                                          size: 16,
                                          color: Colors.grey,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Valid until: ${DateFormat('MMM dd').format(item.validUntil)}',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                    const Icon(
                                      Icons.shield_rounded,
                                      size: 20,
                                      color: Color(0xFF4C9A2A),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
