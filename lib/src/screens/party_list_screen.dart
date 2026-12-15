import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';
import 'add_party_screen.dart';

class PartyListScreen extends StatefulWidget {
  final bool pickMode;

  const PartyListScreen({
    super.key,
    this.pickMode = false,
  });

  @override
  State<PartyListScreen> createState() => _PartyListScreenState();
}

class _PartyListScreenState extends State<PartyListScreen> {
  String _query = '';
  bool _onlyFavourites = false;

  @override
  Widget build(BuildContext context) {
    final state = GimBooksScope.of(context);
    final parties = state.parties.where((party) {
      if (_onlyFavourites && !party.isFavourite) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return party.name.toLowerCase().contains(q) ||
          party.gstNumber.toLowerCase().contains(q) ||
          party.mobileNumber.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Party Lists'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
            child: ElevatedButton.icon(
              onPressed: () async {
                final created = await Navigator.push<Party>(
                  context,
                  MaterialPageRoute(builder: (_) => const AddPartyScreen()),
                );
                if (created != null && widget.pickMode && context.mounted) {
                  Navigator.pop(context, created);
                }
              },
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Create New'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'Search Party by Name, GST#, Phone No',
                prefixIcon: Icon(Icons.search, color: AppColors.textMuted),
                fillColor: AppColors.surfaceMuted,
                isDense: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _ActionBoxButton(
                    icon: _onlyFavourites ? Icons.star : Icons.star_border,
                    iconColor: AppColors.primaryGoldDark,
                    label: 'Favourites',
                    selected: _onlyFavourites,
                    onTap: () =>
                        setState(() => _onlyFavourites = !_onlyFavourites),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ActionBoxButton(
                    icon: Icons.tune,
                    iconColor: AppColors.textPrimary,
                    label: 'View Options',
                    onTap: () => showComingSoonSnackBar(context, 'View Options'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ActionBoxButton(
                    icon: Icons.download_outlined,
                    iconColor: AppColors.textPrimary,
                    label: 'Import',
                    onTap: () => showComingSoonSnackBar(context, 'Import Parties'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              itemCount: parties.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final party = parties[index];
                return InkWell(
                  onTap: () {
                    if (widget.pickMode) {
                      Navigator.pop(context, party);
                    }
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          color: AppColors.primaryGold,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  party.name,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () =>
                                    state.togglePartyFavourite(party.id),
                                child: Icon(
                                  party.isFavourite
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 20,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (party.address.isEmpty)
                                const Padding(
                                  padding: EdgeInsets.only(right: 6, top: 1),
                                  child: Icon(
                                    Icons.star,
                                    size: 16,
                                    color: AppColors.primaryGoldDark,
                                  ),
                                ),
                              Expanded(
                                child: Text(
                                  party.address.isNotEmpty
                                      ? party.address
                                      : 'No address available',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    height: 1.35,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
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
    );
  }
}

class _ActionBoxButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ActionBoxButton({
    required this.icon,
    required this.iconColor,
    required this.label,
    this.selected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? AppColors.softGoldFill : AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        side: BorderSide(
          color: selected ? AppColors.primaryGold : AppColors.border,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      ),
      icon: Icon(icon, size: 16, color: iconColor),
      label: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
