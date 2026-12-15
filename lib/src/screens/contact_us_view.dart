import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';

Future<void> showTalkToExpertDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Talk To Our Expert',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Need help getting started or have questions about features, setup, or business support?',
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 18),
            _ExpertButton(
              icon: Icons.phone_in_talk,
              iconColor: AppColors.textPrimary,
              label: 'Speak With Expert',
              onTap: () {
                Navigator.pop(ctx);
                showComingSoonSnackBar(context, 'Phone Support');
              },
            ),
            const SizedBox(height: 10),
            _ExpertButton(
              icon: Icons.chat,
              iconColor: AppColors.successGreen,
              label: 'Chat With Expert',
              onTap: () {
                Navigator.pop(ctx);
                showComingSoonSnackBar(context, 'WhatsApp Support');
              },
            ),
          ],
        ),
      ),
    ),
  );
}

class ContactUsTab extends StatelessWidget {
  const ContactUsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Us')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Talk To Our Expert',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Need help getting started or have questions about features, setup, or business support?',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _ExpertButton(
                      icon: Icons.phone_in_talk,
                      iconColor: AppColors.textPrimary,
                      label: 'Speak With Expert',
                      onTap: () =>
                          showComingSoonSnackBar(context, 'Phone Support'),
                    ),
                    const SizedBox(height: 10),
                    _ExpertButton(
                      icon: Icons.chat,
                      iconColor: AppColors.successGreen,
                      label: 'Chat With Expert',
                      onTap: () =>
                          showComingSoonSnackBar(context, 'WhatsApp Support'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpertButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _ExpertButton({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
