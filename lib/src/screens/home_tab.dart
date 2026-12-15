import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/action_grid_tile.dart';
import '../widgets/common_ui.dart';
import '../widgets/promo_banner.dart';
import '../widgets/top_summary_card.dart';

class HomeTab extends StatelessWidget {
  final VoidCallback onOpenDrawer;
  final VoidCallback onCreateInvoice;
  final VoidCallback onOpenInvoices;
  final VoidCallback onOpenQuotations;
  final VoidCallback onOpenPurchases;
  final VoidCallback onOpenBusinessProfile;

  const HomeTab({
    super.key,
    required this.onOpenDrawer,
    required this.onCreateInvoice,
    required this.onOpenInvoices,
    required this.onOpenQuotations,
    required this.onOpenPurchases,
    required this.onOpenBusinessProfile,
  });

  static const List<DashboardTileData> _quickActions = [
    DashboardTileData(
      label: 'e-Invoice',
      icon: Icons.qr_code_2,
      iconColor: AppColors.purple,
      backgroundColor: AppColors.purpleBg,
    ),
    DashboardTileData(
      label: 'e-Way Bills',
      icon: Icons.local_shipping_outlined,
      iconColor: AppColors.infoBlue,
      backgroundColor: AppColors.infoBlueBg,
    ),
    DashboardTileData(
      label: 'Proforma Invoices',
      icon: Icons.receipt_long_outlined,
      iconColor: AppColors.brown,
      backgroundColor: AppColors.brownBg,
    ),
    DashboardTileData(
      label: 'Payment Receipts',
      icon: Icons.payments_outlined,
      iconColor: AppColors.badgeRed,
      backgroundColor: AppColors.pinkBg,
    ),
    DashboardTileData(
      label: 'Payments Made',
      icon: Icons.outbox_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.warningAmberBg,
    ),
    DashboardTileData(
      label: 'Debit Notes',
      icon: Icons.note_add_outlined,
      iconColor: AppColors.teal,
      backgroundColor: AppColors.tealBg,
    ),
    DashboardTileData(
      label: 'Credit Notes',
      icon: Icons.description_outlined,
      iconColor: AppColors.successGreen,
      backgroundColor: AppColors.successGreenBg,
    ),
    DashboardTileData(
      label: 'Delivery Challans',
      icon: Icons.assignment_outlined,
      iconColor: AppColors.infoBlue,
      backgroundColor: AppColors.infoBlueBg,
    ),
  ];

  static const List<DashboardTileData> _moreOptions = [
    DashboardTileData(
      label: 'Digital Signature',
      icon: Icons.draw_outlined,
      iconColor: AppColors.successGreen,
      backgroundColor: AppColors.successGreenBg,
      badgeText: 'New',
    ),
    DashboardTileData(
      label: 'Inventory',
      icon: Icons.inventory_2_outlined,
      iconColor: AppColors.infoBlue,
      backgroundColor: AppColors.infoBlueBg,
    ),
    DashboardTileData(
      label: 'Ledgers',
      icon: Icons.menu_book_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.warningAmberBg,
    ),
    DashboardTileData(
      label: 'Reports',
      icon: Icons.analytics_outlined,
      iconColor: AppColors.successGreen,
      backgroundColor: AppColors.successGreenBg,
    ),
    DashboardTileData(
      label: 'Expenses',
      icon: Icons.account_balance_wallet_outlined,
      iconColor: AppColors.infoBlue,
      backgroundColor: AppColors.infoBlueBg,
    ),
    DashboardTileData(
      label: 'Refund Voucher',
      icon: Icons.currency_exchange,
      iconColor: AppColors.pink,
      backgroundColor: AppColors.pinkBg,
    ),
    DashboardTileData(
      label: 'Purchase Orders',
      icon: Icons.shopping_cart_outlined,
      iconColor: AppColors.warningAmber,
      backgroundColor: AppColors.warningAmberBg,
    ),
    DashboardTileData(
      label: 'GSTR Filing',
      icon: Icons.upload_file_outlined,
      iconColor: AppColors.indigo,
      backgroundColor: AppColors.indigoSoft,
    ),
    DashboardTileData(
      label: 'Export Invoice',
      icon: Icons.public_outlined,
      iconColor: AppColors.infoBlue,
      backgroundColor: AppColors.infoBlueBg,
      badgeText: 'New',
    ),
    DashboardTileData(
      label: 'E-Invoice QR Scanner',
      icon: Icons.qr_code_scanner,
      iconColor: AppColors.indigo,
      backgroundColor: AppColors.indigoSoft,
    ),
    DashboardTileData(
      label: 'TDS',
      icon: Icons.percent,
      iconColor: AppColors.slate,
      backgroundColor: AppColors.slateBg,
    ),
    DashboardTileData(
      label: 'Festive Greetings',
      icon: Icons.celebration_outlined,
      iconColor: AppColors.infoBlue,
      backgroundColor: AppColors.infoBlueBg,
    ),
    DashboardTileData(
      label: 'HSN/SAC Finder',
      icon: Icons.manage_search,
      iconColor: AppColors.badgeRed,
      backgroundColor: AppColors.pinkBg,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final state = GimBooksScope.of(context);
    final business = state.business;

    return Column(
      children: [
        // Authentic Gold Header Bar
        Container(
          color: AppColors.primaryGold,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(6, 8, 12, 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const _StaggeredMenuIcon(),
                    tooltip: 'Open Menu',
                    onPressed: onOpenDrawer,
                  ),
                  const SizedBox(width: 2),
                  Expanded(
                    child: InkWell(
                      onTap: onOpenBusinessProfile,
                      borderRadius: BorderRadius.circular(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            business.firmName,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 17.5,
                              height: 1.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryGoldDark,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              business.isRegistered
                                  ? 'GST Registered'
                                  : 'Unregistered',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: onCreateInvoice,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                    ),
                    icon: const Icon(Icons.edit_square, size: 19),
                    label: const Text(
                      'Create Invoice',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Scrollable Dashboard Body
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 92),
            child: Column(
              children: [
                // Header Extension + Overlapping Top Summary Cards
                Stack(
                  children: [
                    Container(
                      height: 52,
                      color: AppColors.primaryGold,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TopSummaryCard(
                              label: 'Invoices',
                              icon: Icons.receipt_long,
                              iconColor: AppColors.warningAmber,
                              iconBgColor: AppColors.softGoldFill,
                              count: state.invoices.length,
                              onTap: onOpenInvoices,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TopSummaryCard(
                              label: 'Quotations',
                              icon: Icons.fact_check_outlined,
                              iconColor: AppColors.teal,
                              iconBgColor: AppColors.tealBg,
                              count: state.quotations.length,
                              onTap: onOpenQuotations,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TopSummaryCard(
                              label: 'Purchases',
                              icon: Icons.shopping_bag_outlined,
                              iconColor: AppColors.slate,
                              iconBgColor: AppColors.slateBg,
                              count: state.purchases.length,
                              onTap: onOpenPurchases,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Quick Actions Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Quick Actions',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              childAspectRatio: 0.78,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 6,
                            ),
                            itemCount: _quickActions.length,
                            itemBuilder: (context, index) {
                              final item = _quickActions[index];
                              return ActionGridTile(
                                item: item,
                                onTap: () {
                                  if (item.label == 'e-Invoice') {
                                    onOpenInvoices();
                                  } else {
                                    showComingSoonSnackBar(context, item.label);
                                  }
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // More Options Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'More Options',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    showComingSoonSnackBar(context, 'All Options'),
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.indigo,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                ),
                                child: const Text(
                                  'View All',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.indigo,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              childAspectRatio: 0.78,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 6,
                            ),
                            itemCount: _moreOptions.length,
                            itemBuilder: (context, index) {
                              final item = _moreOptions[index];
                              return ActionGridTile(
                                item: item,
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

                // Promo Banner
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: PromoBanner(onCreateInvoice: onCreateInvoice),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Staggered 3-line menu icon matching the GimBooks app bar.
class _StaggeredMenuIcon extends StatelessWidget {
  const _StaggeredMenuIcon();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _bar(20),
        const SizedBox(height: 4),
        _bar(14),
        const SizedBox(height: 4),
        _bar(9),
      ],
    );
  }

  Widget _bar(double width) {
    return Container(
      width: width,
      height: 2,
      decoration: BoxDecoration(
        color: AppColors.textPrimary,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
