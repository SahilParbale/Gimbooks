import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'common_ui.dart';

class AppDrawer extends StatelessWidget {
  final VoidCallback onNavigateHome;
  final VoidCallback onOpenBusinessProfile;
  final VoidCallback onOpenPartyList;
  final VoidCallback onOpenContactUs;

  const AppDrawer({
    super.key,
    required this.onNavigateHome,
    required this.onOpenBusinessProfile,
    required this.onOpenPartyList,
    required this.onOpenContactUs,
  });

  @override
  Widget build(BuildContext context) {
    final business = GimBooksScope.of(context).business;

    return Drawer(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header
            InkWell(
              onTap: () {
                Navigator.pop(context);
                onOpenBusinessProfile();
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGold,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primaryGoldDark,
                          width: 1.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.receipt_long,
                        color: AppColors.textPrimary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            business.mobileNumber.replaceFirst('+91 ', ''),
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            business.firmName,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.textPrimary,
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            _DrawerItem(
              icon: Icons.home_outlined,
              label: 'Home',
              onTap: () {
                Navigator.pop(context);
                onNavigateHome();
              },
            ),
            _DrawerItem(
              icon: Icons.chat_bubble_outline,
              label: 'Whatsapp Stickers',
              isNew: true,
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Whatsapp Stickers');
              },
            ),
            _DrawerItem(
              icon: Icons.group_add_outlined,
              label: 'Refer & Earn',
              isNew: true,
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Refer & Earn');
              },
            ),
            _DrawerItem(
              icon: Icons.manage_accounts_outlined,
              label: 'Profile Information',
              isNew: true,
              onTap: () {
                Navigator.pop(context);
                onOpenBusinessProfile();
              },
            ),
            const Divider(),
            const _DrawerSectionTitle('MASTERS'),
            _DrawerItem(
              icon: Icons.inventory_2_outlined,
              label: 'Product List',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Product List');
              },
            ),
            _DrawerItem(
              icon: Icons.person_outline,
              label: 'Buyer List',
              onTap: () {
                Navigator.pop(context);
                onOpenPartyList();
              },
            ),
            _DrawerItem(
              icon: Icons.storefront_outlined,
              label: 'Seller List',
              onTap: () {
                Navigator.pop(context);
                onOpenPartyList();
              },
            ),
            const Divider(),
            const _DrawerSectionTitle('HELP CENTER'),
            _DrawerItem(
              icon: Icons.play_circle_outline,
              label: 'Tutorial Videos',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Tutorial Videos');
              },
            ),
            _DrawerItem(
              icon: Icons.call_outlined,
              label: 'Contact Us',
              onTap: () {
                Navigator.pop(context);
                onOpenContactUs();
              },
            ),
            _DrawerItem(
              icon: Icons.help_outline,
              label: 'Help Center',
              onTap: () {
                Navigator.pop(context);
                onOpenContactUs();
              },
            ),
            const Divider(),
            const _DrawerSectionTitle('GENERAL'),
            _DrawerItem(
              icon: Icons.groups_outlined,
              label: 'Manage Accounts',
              onTap: () {
                Navigator.pop(context);
                onOpenBusinessProfile();
              },
            ),
            _DrawerItem(
              icon: Icons.language_outlined,
              label: 'Our Web Panel',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Our Web Panel');
              },
            ),
            _DrawerItem(
              icon: Icons.star_border,
              label: 'Rate App',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Rate App');
              },
            ),
            _DrawerItem(
              icon: Icons.system_update_outlined,
              label: 'Update App',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'App is up to date');
              },
            ),
            _DrawerItem(
              icon: Icons.restore,
              label: 'Restore Deleted Documents',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Restore Deleted Documents');
              },
            ),
            _DrawerItem(
              icon: Icons.logout,
              label: 'Logout',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Logout');
              },
            ),
            _DrawerItem(
              icon: Icons.public_off_outlined,
              label: 'Logout From All Device',
              onTap: () {
                Navigator.pop(context);
                showComingSoonSnackBar(context, 'Logout From All Device');
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _DrawerSectionTitle extends StatelessWidget {
  final String title;
  const _DrawerSectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12.5,
          letterSpacing: 0.6,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isNew;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    this.isNew = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 1),
      leading: Icon(icon, size: 22, color: AppColors.textPrimary),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: isNew
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.badgeRed,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'New',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
      onTap: onTap,
    );
  }
}
