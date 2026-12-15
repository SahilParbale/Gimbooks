import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';

class AddPartyScreen extends StatefulWidget {
  const AddPartyScreen({super.key});

  @override
  State<AddPartyScreen> createState() => _AddPartyScreenState();
}

class _AddPartyScreenState extends State<AddPartyScreen> {
  final _gstController = TextEditingController();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  String _billingAddress = '';

  String _creditPeriod = 'Select';
  double _openingBalance = 0;
  bool _isToReceive = true;

  String _partyType = 'Buyer';
  String _gstTreatment = 'CONSUMER';
  bool _tdsApplicable = false;
  bool _tcsApplicable = false;
  String _email = '';

  @override
  void dispose() {
    _gstController.dispose();
    _nameController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  void _saveParty() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter Company Name')),
      );
      return;
    }

    final party = Party(
      id: 'p_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      gstNumber: _gstController.text.trim(),
      mobileNumber: _mobileController.text.trim(),
      address: _billingAddress,
      partyType: _partyType,
      gstTreatment: _gstTreatment,
      email: _email,
      openingBalance: _openingBalance,
      isToReceive: _isToReceive,
    );
    GimBooksScope.of(context).addParty(party);
    Navigator.pop(context, party);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Add New Party'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
            child: ElevatedButton(
              onPressed: _saveParty,
              child: const Text('Save'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: AppColors.surface,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _gstController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'Party GST Number',
                      prefixIcon: Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.indigo,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _nameController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      labelText: 'Company Name',
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Mobile Number',
                    ),
                  ),
                  const SizedBox(height: 14),
                  SoftGoldActionButton(
                    label: _billingAddress.isEmpty
                        ? 'Billing Address'
                        : _billingAddress,
                    onTap: _openBillingAddressDialog,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              color: AppColors.surface,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.list_alt_outlined, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Additional Fields',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () =>
                        showComingSoonSnackBar(context, 'Additional Fields'),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add_circle, color: AppColors.indigo, size: 22),
                        SizedBox(width: 8),
                        Text(
                          'Add Fields',
                          style: TextStyle(
                            color: AppColors.indigo,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              color: AppColors.surface,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: const Text(
                  'Credit Details',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  _openingBalance > 0
                      ? 'Opening Balance: ${formatCurrency(_openingBalance)} (${_isToReceive ? 'To Receive' : 'To Pay'})'
                      : 'Opening Balance, Payment Terms',
                  style: const TextStyle(fontSize: 12.5),
                ),
                trailing: OutlinedButton(
                  onPressed: _openCreditDetailsSheet,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.softGoldFill,
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.primaryGold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text('+ Add'),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              color: AppColors.surface,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: const Text(
                  'Other Details',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '$_partyType • $_gstTreatment',
                  style: const TextStyle(fontSize: 12.5),
                ),
                trailing: OutlinedButton(
                  onPressed: _openOtherDetailsSheet,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.softGoldFill,
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.primaryGold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text('+ Add'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openBillingAddressDialog() async {
    final controller = TextEditingController(text: _billingAddress);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Billing Address'),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Enter full address'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null) {
      setState(() => _billingAddress = result);
    }
  }

  void _openCreditDetailsSheet() {
    final balanceController = TextEditingController(
      text: _openingBalance > 0 ? _openingBalance.toStringAsFixed(0) : '',
    );
    String period = _creditPeriod;
    bool toReceive = _isToReceive;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                20,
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
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Terms',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Credit Period (Days)',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 150,
                        child: DropdownButtonFormField<String>(
                          initialValue: period,
                          items: const [
                            DropdownMenuItem(value: 'Select', child: Text('Select')),
                            DropdownMenuItem(value: '15 Days', child: Text('15 Days')),
                            DropdownMenuItem(value: '30 Days', child: Text('30 Days')),
                            DropdownMenuItem(value: '45 Days', child: Text('45 Days')),
                          ],
                          onChanged: (v) {
                            if (v != null) setSheetState(() => period = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Opening Balance',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: balanceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(prefixText: '₹  '),
                  ),
                  const SizedBox(height: 8),
                  RadioGroup<bool>(
                    groupValue: toReceive,
                    onChanged: (v) {
                      if (v != null) setSheetState(() => toReceive = v);
                    },
                    child: const Row(
                      children: [
                        Radio<bool>(
                          value: true,
                          activeColor: AppColors.indigo,
                        ),
                        Text('To Receive'),
                        SizedBox(width: 16),
                        Radio<bool>(
                          value: false,
                          activeColor: AppColors.indigo,
                        ),
                        Text('To Pay'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _creditPeriod = period;
                          _openingBalance =
                              double.tryParse(balanceController.text) ?? 0;
                          _isToReceive = toReceive;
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

  void _openOtherDetailsSheet() {
    final emailController = TextEditingController(text: _email);
    String partyType = _partyType;
    String treatment = _gstTreatment;
    bool tds = _tdsApplicable;
    bool tcs = _tcsApplicable;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                20,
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
                        'Party Type',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: 150,
                        child: DropdownButtonFormField<String>(
                          initialValue: partyType,
                          items: const [
                            DropdownMenuItem(value: 'Buyer', child: Text('Buyer')),
                            DropdownMenuItem(value: 'Seller', child: Text('Seller')),
                            DropdownMenuItem(value: 'Both', child: Text('Both')),
                          ],
                          onChanged: (v) {
                            if (v != null) setSheetState(() => partyType = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'GST Treatment Type',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: 185,
                        child: DropdownButtonFormField<String>(
                          initialValue: treatment,
                          isExpanded: true,
                          items: const [
                            DropdownMenuItem(
                              value: 'CONSUMER',
                              child: Text('CONSUMER'),
                            ),
                            DropdownMenuItem(
                              value: 'REGISTERED_REGULAR',
                              child: Text('REGISTERED REGULAR'),
                            ),
                            DropdownMenuItem(
                              value: 'UNREGISTERED',
                              child: Text('UNREGISTERED'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setSheetState(() => treatment = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: tds,
                    onChanged: (v) => setSheetState(() => tds = v ?? false),
                    title: const Text('TDS Applicable'),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: tcs,
                    onChanged: (v) => setSheetState(() => tcs = v ?? false),
                    title: const Text('TCS Applicable'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email ID'),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'This email id will be used to send vouchers and party statements when you use the "Send Email" feature in GimBooks.',
                    style: TextStyle(fontSize: 11.5, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _partyType = partyType;
                          _gstTreatment = treatment;
                          _tdsApplicable = tds;
                          _tcsApplicable = tcs;
                          _email = emailController.text.trim();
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
}
