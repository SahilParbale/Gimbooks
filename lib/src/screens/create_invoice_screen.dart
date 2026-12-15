import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';
import 'edit_business_screen.dart';
import 'party_list_screen.dart';

class CreateInvoiceScreen extends StatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  State<CreateInvoiceScreen> createState() => _CreateInvoiceScreenState();
}

class _CreateInvoiceScreenState extends State<CreateInvoiceScreen> {
  String _invoiceType = 'Tax Invoice/E-Invoice';
  String _prefix = 'INV';
  late int _voucherNumber;
  DateTime _invoiceDate = DateTime.now();
  String _dueDateOption = 'No Due Date';
  DateTime? _dueDate;
  Party? _buyer;
  final List<LineItem> _items = [];
  bool _showOptional = true;
  bool _initialized = false;

  static const List<String> _invoiceTypes = [
    'Tax Invoice/E-Invoice',
    'E-Invoice',
    'Export Invoice',
    'Bill of Supply',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _voucherNumber = GimBooksScope.of(context).nextInvoiceNumber;
      _initialized = true;
    }
  }

  double get _totalAmount =>
      _items.fold(0, (sum, item) => sum + item.total);

  @override
  Widget build(BuildContext context) {
    final business = GimBooksScope.of(context).business;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        title: const Text('Create Invoice'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => showComingSoonSnackBar(context, 'Invoice Settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Invoice Type Bar
          Container(
            width: double.infinity,
            color: AppColors.primaryGold,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _invoiceType,
                dropdownColor: AppColors.surface,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.textPrimary,
                ),
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
                items: _invoiceTypes
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _invoiceType = v);
                },
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Voucher Summary Strip
                  InkWell(
                    onTap: _openVoucherDetailsSheet,
                    child: Container(
                      width: double.infinity,
                      color: AppColors.surface,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$_prefix$_voucherNumber',
                                  style: const TextStyle(
                                    color: AppColors.indigo,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today_outlined,
                                      size: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      formatDisplayDate(_invoiceDate),
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.textPrimary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Business Profile Section
                  Container(
                    width: double.infinity,
                    color: AppColors.surface,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EditBusinessScreen(),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                business.firmName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                        ),
                        if (!business.isRegistered) ...[
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const EditBusinessScreen(),
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.surfaceMuted,
                              foregroundColor: AppColors.textPrimary,
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: const Size(double.infinity, 44),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Complete Business Profile'),
                                SizedBox(width: 6),
                                Icon(Icons.chevron_right, size: 18),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Buyer Details
                  Container(
                    width: double.infinity,
                    color: AppColors.surface,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.person_outline, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Buyer Details',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_buyer != null)
                          Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _buyer!.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.5,
                                        ),
                                      ),
                                      if (_buyer!.address.isNotEmpty)
                                        Text(
                                          _buyer!.address,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            color: AppColors.textSecondary,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, size: 18),
                                  onPressed: () =>
                                      setState(() => _buyer = null),
                                ),
                              ],
                            ),
                          ),
                        SoftGoldActionButton(
                          label: _buyer == null ? 'Select Buyer' : 'Change Buyer',
                          onTap: () async {
                            final selected = await Navigator.push<Party>(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const PartyListScreen(pickMode: true),
                              ),
                            );
                            if (selected != null) {
                              setState(() => _buyer = selected);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Items / Services
                  Container(
                    width: double.infinity,
                    color: AppColors.surface,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.inventory_2_outlined, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Items / Services',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_items.isNotEmpty)
                          ...List.generate(_items.length, (index) {
                            final item = _items[index];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceMuted,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          '${item.quantity} ${item.unit} × ${formatCurrency(item.rate)} (GST ${item.gstPercent.toStringAsFixed(0)}%)',
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    formatCurrency(item.total),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, size: 18),
                                    onPressed: () =>
                                        setState(() => _items.removeAt(index)),
                                  ),
                                ],
                              ),
                            );
                          }),
                        SoftGoldActionButton(
                          label: 'Add Item',
                          onTap: _openAddItemDialog,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Optional Details
                  Container(
                    width: double.infinity,
                    color: AppColors.surface,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () =>
                              setState(() => _showOptional = !_showOptional),
                          child: Row(
                            children: [
                              const Text(
                                'Optional Details',
                                style: TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                _showOptional
                                    ? Icons.keyboard_arrow_down
                                    : Icons.keyboard_arrow_right,
                              ),
                            ],
                          ),
                        ),
                        if (_showOptional) ...[
                          const SizedBox(height: 14),
                          _OptionalRow(
                            icon: Icons.local_shipping_outlined,
                            label: 'Transport Details',
                            onTap: () => showComingSoonSnackBar(
                              context,
                              'Transport Details',
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Row(
                            children: [
                              Icon(Icons.list_alt_outlined, size: 20),
                              SizedBox(width: 10),
                              Text(
                                'Additional Fields',
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          InkWell(
                            onTap: () => showComingSoonSnackBar(
                              context,
                              'Additional Fields',
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add_circle,
                                  color: AppColors.indigo,
                                  size: 20,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Add Fields',
                                  style: TextStyle(
                                    color: AppColors.indigo,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          _OptionalRow(
                            icon: Icons.article_outlined,
                            label: 'Other Details',
                            onTap: () =>
                                showComingSoonSnackBar(context, 'Other Details'),
                          ),
                          const SizedBox(height: 14),
                          _OptionalRow(
                            icon: Icons.account_balance_outlined,
                            label: 'Bank Details',
                            onTap: () =>
                                showComingSoonSnackBar(context, 'Bank Details'),
                          ),
                          const SizedBox(height: 16),
                          const Row(
                            children: [
                              Icon(Icons.assignment_outlined, size: 20),
                              SizedBox(width: 10),
                              Text(
                                'Terms and Conditions',
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '1. This is an electronically generated document.\n2. All disputes are subject to jurisdiction.',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                                Icon(Icons.keyboard_arrow_down),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          _OptionalRow(
                            icon: Icons.draw_outlined,
                            label: 'Signature and Stamp',
                            onTap: () => showComingSoonSnackBar(
                              context,
                              'Signature and Stamp',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          // Sticky Bottom Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Total Invoice Amount  ',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Icon(
                        Icons.south_west,
                        size: 14,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        formatCurrency(_totalAmount),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.successGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveInvoice,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Save Invoice'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _saveInvoice() {
    GimBooksScope.of(context).addInvoice(
      InvoiceRecord(
        prefix: _prefix,
        number: _voucherNumber,
        type: _invoiceType,
        date: _invoiceDate,
        dueDate: _dueDate,
        buyer: _buyer,
        items: List.of(_items),
      ),
    );
    Navigator.pop(context);
  }

  void _openVoucherDetailsSheet() {
    final numberController = TextEditingController(text: '$_voucherNumber');
    String prefix = _prefix;
    DateTime date = _invoiceDate;
    String dueOption = _dueDateOption;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(ctx).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Voucher Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Invoice Number',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: prefix,
                          items: const [
                            DropdownMenuItem(value: 'INV', child: Text('INV')),
                            DropdownMenuItem(value: 'TAX', child: Text('TAX')),
                            DropdownMenuItem(value: 'EXP', child: Text('EXP')),
                          ],
                          onChanged: (v) {
                            if (v != null) setSheetState(() => prefix = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: numberController,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Invoice Date',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: date,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );
                      if (picked != null) setSheetState(() => date = picked);
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      child: Text(formatDisplayDate(date)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Due Date',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: dueOption,
                          items: const [
                            DropdownMenuItem(
                              value: 'No Due Date',
                              child: Text('No Due Date'),
                            ),
                            DropdownMenuItem(
                              value: '7 Days',
                              child: Text('7 Days'),
                            ),
                            DropdownMenuItem(
                              value: '15 Days',
                              child: Text('15 Days'),
                            ),
                            DropdownMenuItem(
                              value: '30 Days',
                              child: Text('30 Days'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setSheetState(() => dueOption = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            suffixIcon: Icon(Icons.calendar_today_outlined),
                          ),
                          child: Text(
                            dueOption == 'No Due Date' ? '-' : dueOption,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _prefix = prefix;
                          _voucherNumber =
                              int.tryParse(numberController.text) ??
                                  _voucherNumber;
                          _invoiceDate = date;
                          _dueDateOption = dueOption;
                        });
                        Navigator.pop(ctx);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openAddItemDialog() async {
    final nameController = TextEditingController();
    final qtyController = TextEditingController(text: '1');
    final rateController = TextEditingController();
    double gst = 18;

    final item = await showDialog<LineItem>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Item / Service'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Item Name'),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: qtyController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Qty'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: rateController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Rate (₹)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<double>(
                  initialValue: gst,
                  decoration: const InputDecoration(labelText: 'GST %'),
                  items: const [
                    DropdownMenuItem(value: 0, child: Text('0%')),
                    DropdownMenuItem(value: 5, child: Text('5%')),
                    DropdownMenuItem(value: 12, child: Text('12%')),
                    DropdownMenuItem(value: 18, child: Text('18%')),
                    DropdownMenuItem(value: 28, child: Text('28%')),
                  ],
                  onChanged: (v) {
                    if (v != null) setDialogState(() => gst = v);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final qty = double.tryParse(qtyController.text) ?? 1;
                final rate = double.tryParse(rateController.text) ?? 0;
                if (name.isEmpty) return;
                Navigator.pop(
                  ctx,
                  LineItem(
                    name: name,
                    quantity: qty,
                    rate: rate,
                    gstPercent: gst,
                  ),
                );
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    if (item != null) {
      setState(() => _items.add(item));
    }
  }
}

class _OptionalRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _OptionalRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textPrimary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 15, color: AppColors.textPrimary),
          ),
        ),
        IndigoAddPill(onTap: onTap),
      ],
    );
  }
}
