import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';

class GimBooksPayTab extends StatelessWidget {
  final VoidCallback onOpenProfile;
  final VoidCallback onCreateInvoice;

  const GimBooksPayTab({
    super.key,
    required this.onOpenProfile,
    required this.onCreateInvoice,
  });

  static const List<({String label, IconData icon, Color color})> _billItems = [
    (label: 'Mobile\nPrepaid', icon: Icons.bolt_outlined, color: AppColors.warningAmber),
    (label: 'Mobile\nPostpaid', icon: Icons.smartphone_outlined, color: AppColors.warningAmber),
    (label: 'FASTag', icon: Icons.directions_car_outlined, color: AppColors.successGreen),
    (label: 'Electricity', icon: Icons.lightbulb_outline, color: AppColors.warningAmber),
    (label: 'Gas', icon: Icons.local_fire_department_outlined, color: AppColors.warningAmber),
    (label: 'Insurance\n(Health / V...', icon: Icons.health_and_safety_outlined, color: AppColors.warningAmber),
    (label: 'DTH', icon: Icons.settings_input_antenna, color: AppColors.warningAmber),
    (label: 'Broadband\nPostpaid', icon: Icons.router_outlined, color: AppColors.warningAmber),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.scaffoldBg,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header
              Row(
                children: [
                  GestureDetector(
                    onTap: onOpenProfile,
                    child: Container(
                      width: 46,
                      height: 46,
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
                        color: AppColors.textSecondary,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'GimBooks Pay',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => showComingSoonSnackBar(context, 'Instant Pay'),
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGold,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.payments_outlined,
                            size: 18,
                            color: AppColors.textPrimary,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'PAY',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Bharat Connect Tag
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.indigoSoft,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.hub_outlined,
                      size: 18,
                      color: AppColors.indigo,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Bharat\nConnect',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.05,
                      fontWeight: FontWeight.w700,
                      color: AppColors.badgeRed,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Business Payments & Tax Payments Side-by-Side Cards
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _PayFeatureCard(
                        title: 'Business\nPayments',
                        subtitle: 'WITH CREDIT CARD',
                        ratePill: 'Starting from 1.55%',
                        icon: Icons.account_balance,
                        iconColor: AppColors.infoBlue,
                        onTap: () => showComingSoonSnackBar(
                          context,
                          'Business Payments',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _PayFeatureCard(
                        title: 'Tax Payments',
                        icon: Icons.folder_special,
                        iconColor: AppColors.infoBlue,
                        onTap: () =>
                            showComingSoonSnackBar(context, 'Tax Payments'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Recharge and Bills Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recharge and Bills',
                            style: TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          InkWell(
                            onTap: () =>
                                showComingSoonSnackBar(context, 'All Bills'),
                            child: const Row(
                              children: [
                                Text(
                                  'View All',
                                  style: TextStyle(
                                    color: AppColors.indigo,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: AppColors.indigo,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.bolt,
                            size: 14,
                            color: AppColors.warningAmber,
                          ),
                          const SizedBox(width: 3),
                          const Text(
                            'INSTANT',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.warningAmber,
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.softGoldFill,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.primaryGold),
                            ),
                            child: const Text(
                              'Free',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          childAspectRatio: 0.85,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: _billItems.length,
                        itemBuilder: (context, index) {
                          final item = _billItems[index];
                          return InkWell(
                            onTap: () => showComingSoonSnackBar(
                              context,
                              item.label.replaceAll('\n', ' '),
                            ),
                            borderRadius: BorderRadius.circular(10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(item.icon, size: 28, color: item.color),
                                const SizedBox(height: 8),
                                Text(
                                  item.label,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    height: 1.2,
                                    color: AppColors.textPrimary,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Bottom Showcase Promo Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                decoration: BoxDecoration(
                  color: AppColors.softGoldTint,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryGold, width: 1),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Create an Invoice in 5 sec using',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'GimBooks',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.brown,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: onCreateInvoice,
                        icon: const Icon(Icons.edit_square, size: 18),
                        label: const Text('Create Invoice Now'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Powered By Bharat Connect',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PayFeatureCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? ratePill;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _PayFeatureCard({
    required this.title,
    this.subtitle,
    this.ratePill,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
              const SizedBox(height: 6),
              const Row(
                children: [
                  Icon(Icons.bolt, size: 13, color: AppColors.warningAmber),
                  SizedBox(width: 2),
                  Text(
                    'INSTANT',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.warningAmber,
                    ),
                  ),
                ],
              ),
              if (ratePill != null) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.softGoldFill,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.primaryGold),
                  ),
                  child: Text(
                    ratePill!,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.infoBlueBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 30, color: iconColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
