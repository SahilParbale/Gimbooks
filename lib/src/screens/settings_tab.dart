import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/action_grid_tile.dart';
import '../widgets/common_ui.dart';

class SettingsTab extends StatelessWidget {
  final VoidCallback onOpenBusinessProfile;
  final VoidCallback onOpenContactUs;

  const SettingsTab({
    super.key,
    required this.onOpenBusinessProfile,
    required this.onOpenContactUs,
  });

  static const List<DashboardTileData> _documentSettings = [
    DashboardTileData(
      label: 'Invoices',
      icon: Icons.receipt_long_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.softGoldFill,
    ),
    DashboardTileData(
      label: 'Purchases',
      icon: Icons.description_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.softGoldFill,
    ),
    DashboardTileData(
      label: 'Inventory',
      icon: Icons.inventory_2_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.softGoldFill,
    ),
    DashboardTileData(
      label: 'eWay Bills',
      icon: Icons.local_shipping_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.softGoldFill,
      badgeText: 'Setup',
    ),
    DashboardTileData(
      label: 'E-Invoices',
      icon: Icons.qr_code_2,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.softGoldFill,
      badgeText: 'Setup',
    ),
    DashboardTileData(
      label: 'Expenses',
      icon: Icons.savings_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.softGoldFill,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final business = GimBooksScope.of(context).business;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 112,
                color: AppColors.primaryGold,
              ),
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                  child: Card(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      business.firmName,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      business.city.isNotEmpty
                                          ? '${business.city}, ${business.state}'
                                          : 'Business address not added',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    InkWell(
                                      onTap: onOpenBusinessProfile,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.softGoldFill,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: const Text(
                                          '+ Add More Details',
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              DashedRoundedBox(
                                width: 76,
                                height: 76,
                                isCircle: true,
                                borderColor: AppColors.primaryGoldDark,
                                fillColor: AppColors.surfaceMuted,
                                onTap: onOpenBusinessProfile,
                                child: const Text(
                                  'ADD\nLOGO',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryGoldDark,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        ListTile(
                          leading: const CircleAvatar(
                            radius: 17,
                            backgroundColor: AppColors.scaffoldBg,
                            child: Icon(
                              Icons.person,
                              size: 19,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          title: const Text(
                            'Accounts Settings',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          onTap: onOpenBusinessProfile,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // GimBooks 2.0 Upgrade Banner (flat clean yellow, no noise)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: InkWell(
              onTap: () => showComingSoonSnackBar(context, 'GimBooks 2.0'),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryGold,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.primaryGoldDark),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Upgrade to New Experience with',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.slate,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              '100+ Features',
                              style: TextStyle(
                                color: AppColors.primaryGold,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.textPrimary),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            'GimBooks',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            '2.0',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Change Template
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 17,
                  backgroundColor: AppColors.scaffoldBg,
                  child: Icon(
                    Icons.palette_outlined,
                    size: 19,
                    color: AppColors.textPrimary,
                  ),
                ),
                title: const Text(
                  'Change Template',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                onTap: () => showComingSoonSnackBar(context, 'Change Template'),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Document Settings
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Document Settings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 1.05,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: _documentSettings.length,
                      itemBuilder: (context, index) {
                        final item = _documentSettings[index];
                        return ActionGridTile(
                          item: item,
                          circleSize: 44,
                          iconSize: 22,
                          onTap: () =>
                              showComingSoonSnackBar(context, item.label),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Join WhatsApp Channel
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.successGreenBg,
                  child: Icon(
                    Icons.chat,
                    size: 20,
                    color: AppColors.successGreen,
                  ),
                ),
                title: const Text(
                  'Join WhatsApp Channel',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  'and get exclusive updates and tips',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                ),
                onTap: () =>
                    showComingSoonSnackBar(context, 'WhatsApp Channel'),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Get Help Card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 10, 16, 6),
                      child: Text(
                        'Get Help',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    _HelpRow(
                      icon: Icons.phone_in_talk_outlined,
                      label: 'Help and Support',
                      onTap: onOpenContactUs,
                    ),
                    _HelpRow(
                      icon: Icons.play_arrow_outlined,
                      label: 'How-to videos',
                      onTap: () =>
                          showComingSoonSnackBar(context, 'How-to videos'),
                    ),
                    _HelpRow(
                      icon: Icons.privacy_tip_outlined,
                      label: 'Privacy Policy',
                      onTap: () =>
                          showComingSoonSnackBar(context, 'Privacy Policy'),
                    ),
                    _HelpRow(
                      icon: Icons.article_outlined,
                      label: 'Terms and Conditions',
                      onTap: () => showComingSoonSnackBar(
                        context,
                        'Terms and Conditions',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Restore & Merge Cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 17,
                  backgroundColor: AppColors.scaffoldBg,
                  child: Icon(Icons.restore, size: 19, color: AppColors.textPrimary),
                ),
                title: const Text(
                  'Restore Deleted Documents',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                onTap: () => showComingSoonSnackBar(
                  context,
                  'Restore Deleted Documents',
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 17,
                  backgroundColor: AppColors.scaffoldBg,
                  child: Icon(Icons.merge_type, size: 19, color: AppColors.textPrimary),
                ),
                title: const Text(
                  'Merge Duplicate',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                onTap: () => showComingSoonSnackBar(context, 'Merge Duplicate'),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'App Version : 1.0.648',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HelpRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 17,
        backgroundColor: AppColors.scaffoldBg,
        child: Icon(icon, size: 19, color: AppColors.textPrimary),
      ),
      title: Text(
        label,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
      ),
      onTap: onTap,
    );
  }
}
