import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';
import 'party_list_screen.dart';

class UploadBillScreen extends StatefulWidget {
  const UploadBillScreen({super.key});

  @override
  State<UploadBillScreen> createState() => _UploadBillScreenState();
}

class _UploadBillScreenState extends State<UploadBillScreen> {
  late TextEditingController _billNoController;
  final TextEditingController _amountController = TextEditingController();
  DateTime _purchaseDate = DateTime.now();
  Party? _selectedSeller;
  int _attachedBillsCount = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _billNoController = TextEditingController(
      text: '${GimBooksScope.of(context).nextPurchaseNumber}',
    );
  }

  @override
  void dispose() {
    _billNoController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('Upload Bill')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Purchase Invoice No.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextField(
                          controller: _billNoController,
                          decoration: const InputDecoration(
                            border: UnderlineInputBorder(),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.border),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.indigo),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Purchase Date',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _purchaseDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2035),
                            );
                            if (picked != null) {
                              setState(() => _purchaseDate = picked);
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: AppColors.border),
                              ),
                            ),
                            child: Text(
                              formatDisplayDate(_purchaseDate),
                              style: const TextStyle(
                                fontSize: 15,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const FormSectionHeader(title: 'Seller Details'),
                  ListTile(
                    onTap: () async {
                      final party = await Navigator.push<Party>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PartyListScreen(pickMode: true),
                        ),
                      );
                      if (party != null) {
                        setState(() => _selectedSeller = party);
                      }
                    },
                    leading: const Icon(Icons.add, color: AppColors.textPrimary),
                    title: Text(
                      _selectedSeller?.name ?? 'Add Seller',
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.playlist_add,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Amount',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: '0.00',
                            border: UnderlineInputBorder(),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.border),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.indigo),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Upload Bills',
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            DashedRoundedBox(
                              width: 90,
                              height: 106,
                              radius: 4,
                              borderColor: AppColors.textSecondary,
                              onTap: () => setState(() => _attachedBillsCount++),
                              child: const Icon(
                                Icons.add,
                                size: 28,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (_attachedBillsCount > 0) ...[
                              const SizedBox(width: 14),
                              Text(
                                '$_attachedBillsCount file(s) attached',
                                style: const TextStyle(
                                  color: AppColors.successGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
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
                    final amount = double.tryParse(_amountController.text) ?? 0;
                    GimBooksScope.of(context).addPurchase(
                      PurchaseBill(
                        billNo: _billNoController.text.trim().isEmpty
                            ? '1'
                            : _billNoController.text.trim(),
                        date: _purchaseDate,
                        seller: _selectedSeller,
                        amount: amount,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Save Purchase Bill'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
