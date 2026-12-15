import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_ui.dart';

class EditBusinessScreen extends StatefulWidget {
  const EditBusinessScreen({super.key});

  @override
  State<EditBusinessScreen> createState() => _EditBusinessScreenState();
}

class _EditBusinessScreenState extends State<EditBusinessScreen> {
  late TextEditingController _gstController;
  late TextEditingController _firmController;
  late TextEditingController _mobileController;
  late TextEditingController _addressController;
  late TextEditingController _cityController;
  late TextEditingController _pincodeController;
  late TextEditingController _panController;
  late TextEditingController _emailController;
  String _selectedState = '';
  bool _initialized = false;

  static const List<String> _states = [
    '',
    'Chhattisgarh',
    'Maharashtra',
    'Delhi',
    'Karnataka',
    'Gujarat',
    'Tamil Nadu',
    'Uttar Pradesh',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    final b = GimBooksScope.of(context).business;
    _gstController = TextEditingController(text: b.gstNumber);
    _firmController = TextEditingController(text: b.firmName);
    _mobileController = TextEditingController(text: b.mobileNumber);
    _addressController = TextEditingController(text: b.address);
    _cityController = TextEditingController(text: b.city);
    _pincodeController = TextEditingController(text: b.pincode);
    _panController = TextEditingController(text: b.panNumber);
    _emailController = TextEditingController(text: b.email);
    _selectedState = _states.contains(b.state) ? b.state : '';
    _initialized = true;
  }

  @override
  void dispose() {
    _gstController.dispose();
    _firmController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _panController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _save() {
    final state = GimBooksScope.of(context);
    state.updateBusiness(
      state.business.copyWith(
        gstNumber: _gstController.text.trim(),
        firmName: _firmController.text.trim().isEmpty
            ? 'My Company'
            : _firmController.text.trim(),
        mobileNumber: _mobileController.text.trim(),
        address: _addressController.text.trim(),
        city: _cityController.text.trim(),
        state: _selectedState,
        pincode: _pincodeController.text.trim(),
        panNumber: _panController.text.trim(),
        email: _emailController.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Business Details'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
            child: ElevatedButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _gstController,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'GST Number',
                prefixIcon: Icon(Icons.verified_user_outlined, color: AppColors.indigo),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _firmController,
              decoration: const InputDecoration(labelText: 'Firm Name'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Mobile Number'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _addressController,
              decoration: const InputDecoration(labelText: 'Address'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(labelText: 'City'),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _selectedState,
              decoration: const InputDecoration(labelText: 'State'),
              items: _states
                  .map(
                    (s) => DropdownMenuItem(
                      value: s,
                      child: Text(s.isEmpty ? 'Select State' : s),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedState = v ?? ''),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _pincodeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Pincode'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _panController,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(labelText: 'PAN Number'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'E-mail'),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                InkWell(
                  onTap: () => showComingSoonSnackBar(context, 'Company Logo'),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 82,
                    height: 82,
                    decoration: BoxDecoration(
                      color: AppColors.scaffoldBg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_photo_alternate_outlined,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Add Photo',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Text(
                  'Company logo',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Row(
              children: [
                Icon(Icons.list_alt_outlined, size: 20),
                SizedBox(width: 8),
                Text(
                  'Additional Fields',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () => showComingSoonSnackBar(context, 'Additional Fields'),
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
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
