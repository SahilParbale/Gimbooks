import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';

class PayProfileScreen extends StatelessWidget {
  final VoidCallback onOpenContactUs;

  const PayProfileScreen({
    super.key,
    required this.onOpenContactUs,
  });

  @override
  Widget build(BuildContext context) {
    final business = GimBooksScope.of(context).business;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Column(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: 110,
                width: double.infinity,
                color: AppColors.softGoldTint,
                padding: const EdgeInsets.fromLTRB(8, 36, 16, 0),
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.chevron_left, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 68),
                child: Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                    color: AppColors.softGoldFill,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryGoldDark,
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    size: 36,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            business.mobileNumber,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // KYC Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          _KycColumn(
                            title: 'Aadhar',
                            highlight: true,
                            onTap: () => showComingSoonSnackBar(
                              context,
                              'Aadhar Verification',
                            ),
                          ),
                          const VerticalDivider(),
                          _KycColumn(
                            title: 'Selfie',
                            highlight: false,
                            onTap: () => showComingSoonSnackBar(
                              context,
                              'Selfie Verification',
                            ),
                          ),
                          const VerticalDivider(),
                          _KycColumn(
                            title: 'Declaration',
                            highlight: false,
                            onTap: () =>
                                showComingSoonSnackBar(context, 'Declaration'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: ListTile(
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.softGoldFill,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.credit_card_outlined,
                        color: AppColors.primaryGoldDark,
                        size: 20,
                      ),
                    ),
                    title: const Text(
                      'Credit Card',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: const Text('0 Cards'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => showComingSoonSnackBar(context, 'Credit Cards'),
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.receipt_long_outlined),
                        title: const Text('Monthly Invoices'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => showComingSoonSnackBar(
                          context,
                          'Monthly Invoices',
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.phone_in_talk_outlined),
                        title: const Text('Contact Us'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: onOpenContactUs,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Text(
              'App Version : 1.0.648',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KycColumn extends StatelessWidget {
  final String title;
  final bool highlight;
  final VoidCallback onTap;

  const _KycColumn({
    required this.title,
    required this.highlight,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Get Verified',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: highlight ? AppColors.indigo : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
