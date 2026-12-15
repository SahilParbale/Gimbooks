import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';
import 'create_quotation_screen.dart';

class QuotationsScreen extends StatefulWidget {
  const QuotationsScreen({super.key});

  @override
  State<QuotationsScreen> createState() => _QuotationsScreenState();
}

class _QuotationsScreenState extends State<QuotationsScreen> {
  static const List<String> _filters = ['All', 'Pending', 'Accepted', 'Cancelled'];
  int _selectedFilter = 1; // Pending highlighted like screenshot
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final quotations = GimBooksScope.of(context).quotations.where((qtn) {
      if (_selectedFilter != 0 && qtn.status != _filters[_selectedFilter]) {
        return false;
      }
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return qtn.code.toLowerCase().contains(q) ||
          (qtn.buyer?.name.toLowerCase().contains(q) ?? false);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quotations'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CreateQuotationScreen()),
            ),
            style: TextButton.styleFrom(foregroundColor: AppColors.textPrimary),
            icon: const Icon(Icons.edit_square, size: 18),
            label: const Text(
              'Create New',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: const InputDecoration(
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search, color: AppColors.textMuted),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: () => showComingSoonSnackBar(context, 'Filters'),
                  icon: const Icon(Icons.tune, color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(right: index < 3 ? 8 : 0),
                    child: FilterPillChip(
                      label: _filters[index],
                      selected: _selectedFilter == index,
                      onTap: () => setState(() => _selectedFilter = index),
                    ),
                  );
                }),
              ),
            ),
          ),
          Expanded(
            child: quotations.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.error,
                          size: 48,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Items not found',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: quotations.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final qtn = quotations[index];
                      return Card(
                        child: ListTile(
                          title: Text(
                            qtn.buyer?.name ?? 'Draft Quotation',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${qtn.code} • Valid until ${formatDisplayDate(qtn.validUntil)}',
                          ),
                          trailing: Text(
                            formatCurrency(qtn.totalAmount),
                            style: const TextStyle(fontWeight: FontWeight.w700),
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
