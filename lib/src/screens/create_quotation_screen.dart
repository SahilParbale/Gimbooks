import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';
import 'edit_business_screen.dart';
import 'party_list_screen.dart';

class CreateQuotationScreen extends StatefulWidget {
  const CreateQuotationScreen({super.key});

  @override
  State<CreateQuotationScreen> createState() => _CreateQuotationScreenState();
}

class _CreateQuotationScreenState extends State<CreateQuotationScreen> {
  final _prefixController = TextEditingController();
  late TextEditingController _noController;
  DateTime _date = DateTime.now();
  DateTime _validUntil = DateTime.now();
  int _consigneeOption = 0;
  Party? _buyer;
  bool _addSignature = true;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _noController = TextEditingController(
        text: '${GimBooksScope.of(context).nextQuotationNumber}',
      );
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _prefixController.dispose();
    _noController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final business = GimBooksScope.of(context).business;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('Create Quotation')),
      body: Column(
        children: [
          // Top Gold Metadata Strip
          Container(
            color: AppColors.primaryGold,
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Quotation\nDate',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      InkWell(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _date,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (picked != null) setState(() => _date = picked);
                        },
                        child: Text(
                          formatDisplayDate(_date),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Quotation\nPrefix',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13),
                      ),
                      TextField(
                        controller: _prefixController,
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                          hintText: 'QTN',
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'Quotation\nNo',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13),
                      ),
                      TextField(
                        controller: _noController,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FormSectionHeader(title: 'Supplier Details'),
                  ListTile(
                    title: Text(business.firmName),
                    trailing: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primaryGold,
                      child: const Icon(
                        Icons.edit,
                        size: 16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EditBusinessScreen(),
                      ),
                    ),
                  ),
                  const FormSectionHeader(title: 'Buyer Details'),
                  ListTile(
                    leading: const Icon(
                      Icons.person_add_alt_1,
                      color: AppColors.primaryGoldDark,
                    ),
                    title: Text(
                      _buyer?.name ?? 'Add Buyer',
                      style: TextStyle(
                        color: _buyer == null
                            ? AppColors.primaryGoldDark
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primaryGold,
                      child: const Icon(
                        Icons.playlist_add,
                        size: 18,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    onTap: () async {
                      final picked = await Navigator.push<Party>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PartyListScreen(pickMode: true),
                        ),
                      );
                      if (picked != null) setState(() => _buyer = picked);
                    },
                  ),
                  const FormSectionHeader(title: 'Consignee Details'),
                  RadioGroup<int>(
                    groupValue: _consigneeOption,
                    onChanged: (v) => setState(() => _consigneeOption = v ?? 0),
                    child: const Column(
                      children: [
                        RadioListTile<int>(
                          value: 0,
                          title: Text('Show Consignee (Same as above)'),
                        ),
                        RadioListTile<int>(
                          value: 1,
                          title: Text('Consignee Not Required'),
                        ),
                        RadioListTile<int>(
                          value: 2,
                          title: Text('Add Consignee (If different from above)'),
                        ),
                      ],
                    ),
                  ),
                  const FormSectionHeader(title: 'Contact Person Details'),
                  ListTile(
                    leading: const Icon(
                      Icons.person_add_alt_1,
                      color: AppColors.primaryGoldDark,
                    ),
                    title: const Text(
                      'Add Contact Person',
                      style: TextStyle(color: AppColors.primaryGoldDark),
                    ),
                    trailing: const CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primaryGold,
                      child: Icon(
                        Icons.playlist_add,
                        size: 18,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    onTap: () => showComingSoonSnackBar(context, 'Contact Person'),
                  ),
                  const FormSectionHeader(title: 'Product Details'),
                  ListTile(
                    leading: const Icon(
                      Icons.playlist_add,
                      color: AppColors.primaryGoldDark,
                    ),
                    title: const Text(
                      'Add Product',
                      style: TextStyle(color: AppColors.primaryGoldDark),
                    ),
                    onTap: () => showComingSoonSnackBar(context, 'Add Product'),
                  ),
                  const FormSectionHeader(title: 'Other Details ( Optional )'),
                  ListTile(
                    leading: const Icon(
                      Icons.playlist_add,
                      color: AppColors.primaryGoldDark,
                    ),
                    title: const Text(
                      'Add Other Details',
                      style: TextStyle(color: AppColors.primaryGoldDark),
                    ),
                    onTap: () => showComingSoonSnackBar(context, 'Other Details'),
                  ),
                  const FormSectionHeader(title: 'Bank Details ( Optional )'),
                  ListTile(
                    leading: const Icon(
                      Icons.playlist_add,
                      color: AppColors.primaryGoldDark,
                    ),
                    title: const Text(
                      'Add Bank Details',
                      style: TextStyle(color: AppColors.primaryGoldDark),
                    ),
                    onTap: () => showComingSoonSnackBar(context, 'Bank Details'),
                  ),
                  const FormSectionHeader(title: 'Terms and Conditions'),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '1. This is an electronically generated document.\n2. All disputes are subject to BUYER CITY jurisdiction',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const Divider(height: 24),
                        const TextField(
                          decoration: InputDecoration(
                            hintText: 'Comment or Special instruction',
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        const Divider(height: 20),
                        const Text(
                          'Quotation Validity',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _validUntil,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2035),
                            );
                            if (picked != null) {
                              setState(() => _validUntil = picked);
                            }
                          },
                          child: Text(
                            formatDisplayDate(_validUntil),
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const FormSectionHeader(title: 'Add Signature ( Optional )'),
                  SwitchListTile(
                    value: _addSignature,
                    activeThumbColor: AppColors.indigo,
                    onChanged: (v) => setState(() => _addSignature = v),
                    title: const Text('Include Digital Signature'),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    GimBooksScope.of(context).addQuotation(
                      QuotationRecord(
                        prefix: _prefixController.text.trim().isEmpty
                            ? 'QTN'
                            : _prefixController.text.trim(),
                        number: int.tryParse(_noController.text) ?? 1,
                        date: _date,
                        validUntil: _validUntil,
                        buyer: _buyer,
                        items: const [],
                      ),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Save Quotation'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
