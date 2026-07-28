import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/i18n_strings.dart';
import '../../features/safety_misinformation/domain/entities/scam_alert_entity.dart';
import '../../features/settings_profile/presentation/cubit/settings_cubit.dart';

class SafetyScamPage extends StatefulWidget {
  const SafetyScamPage({super.key});

  @override
  State<SafetyScamPage> createState() => _SafetyScamPageState();
}

class _SafetyScamPageState extends State<SafetyScamPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  final List<ScamAlertEntity> _alerts = [
    ScamAlertEntity(
      id: 'scam_301',
      productName: 'AgroBoost Plus Fake Fertilizer',
      fakeManufacturer: 'Unlicensed Online Vendor (Facebook Page)',
      district: 'Musanze District',
      riskDescription:
          'Contains zero nitrogen active nutrients. Soil testing confirmed toxic chalk filler destroying bean root systems.',
      verificationStatus: 'Verified Fake',
      reportedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ScamAlertEntity(
      id: 'scam_302',
      productName: 'BioShield 500 Substandard Fungicide',
      fakeManufacturer: 'Musanze Open Market Trader',
      district: 'Nyabihu District',
      riskDescription:
          'Diluted water chemical mix lacking active copper hydroxide ingredients.',
      verificationStatus: 'Under Investigation',
      reportedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    ScamAlertEntity(
      id: 'scam_303',
      productName: 'RAB Certified Hybrid Maize Seeds (Lot 84)',
      fakeManufacturer: 'MINAGRI Official Dealer',
      district: 'All Northern Districts',
      riskDescription:
          'Official government-certified seed lot with 98% germination rate.',
      verificationStatus: 'Safe Certified',
      reportedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  void _showReportScamModal(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String productName = '';
    String vendorLocation = '';
    String details = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Report Suspected Agricultural Scam',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E5631),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Help protect fellow Rwandan farmers by reporting fake seeds, toxic fertilizers, or fraudulent sellers.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Product / Brand Name',
                    prefixIcon: Icon(Icons.warning_amber_rounded),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Enter product name' : null,
                  onSaved: (val) => productName = val!,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Vendor Location / Social Page',
                    prefixIcon: Icon(Icons.storefront_outlined),
                  ),
                  validator: (val) => val == null || val.isEmpty
                      ? 'Enter location/vendor'
                      : null,
                  onSaved: (val) => vendorLocation = val!,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Observation & Risk Details',
                    alignLabelWithHint: true,
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Enter details' : null,
                  onSaved: (val) => details = val!,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('Submit Scam Report'),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      setState(() {
                        _alerts.insert(
                          0,
                          ScamAlertEntity(
                            id: 'scam_${DateTime.now().millisecondsSinceEpoch}',
                            productName: productName,
                            fakeManufacturer: vendorLocation,
                            district: 'Musanze Sector',
                            riskDescription: details,
                            verificationStatus: 'Under Investigation',
                            reportedAt: DateTime.now(),
                          ),
                        );
                      });
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Scam report submitted to AgroSafe verification team.',
                          ),
                          backgroundColor: Color(0xFF1E5631),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final langCode = context.watch<SettingsCubit>().state.settings.languageCode;
    final theme = Theme.of(context);

    final filteredAlerts = _alerts.where((item) {
      if (_searchQuery.isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return item.productName.toLowerCase().contains(q) ||
          item.district.toLowerCase().contains(q) ||
          item.fakeManufacturer.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Safety & Misinformation Protection')),
      body: Column(
        children: [
          // Search & Verify Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Verify product name, brand, or vendor...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredAlerts.length,
              itemBuilder: (context, index) {
                final item = filteredAlerts[index];
                final isFake = item.verificationStatus == 'Verified Fake';
                final isSafe = item.verificationStatus == 'Safe Certified';

                final statusColor = isFake
                    ? Colors.red.shade700
                    : (isSafe ? Colors.green.shade700 : Colors.amber.shade800);

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: statusColor.withValues(alpha: 0.5),
                                ),
                              ),
                              child: Text(
                                item.verificationStatus.toUpperCase(),
                                style: TextStyle(
                                  color: statusColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            Text(
                              DateFormat('MMM dd').format(item.reportedAt),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.productName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Vendor: ${item.fakeManufacturer} • ${item.district}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.riskDescription,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.4,
                            color: theme.textTheme.bodyMedium?.color
                                ?.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showReportScamModal(context),
        backgroundColor: Colors.red.shade800,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.report_problem_outlined),
        label: Text(
          I18nStrings.get('add_incident', langCode) == 'Tanga Ibyago'
              ? 'Tanga Ubutekamutwe'
              : 'Report a Scam',
        ),
      ),
    );
  }
}
