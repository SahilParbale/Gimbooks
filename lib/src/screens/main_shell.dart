import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/bottom_nav_bar.dart';
import 'contact_us_view.dart';
import 'create_invoice_screen.dart';
import 'edit_business_screen.dart';
import 'gimbooks_pay_tab.dart';
import 'home_tab.dart';
import 'invoices_screen.dart';
import 'party_list_screen.dart';
import 'pay_profile_screen.dart';
import 'quotations_screen.dart';
import 'settings_tab.dart';
import 'upload_bill_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  void _openCreateInvoice() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateInvoiceScreen()),
    );
  }

  void _openBusinessProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditBusinessScreen()),
    );
  }

  void _openPartyList() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PartyListScreen()),
    );
  }

  void _openInvoices() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const InvoicesScreen()),
    );
  }

  void _openQuotations() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const QuotationsScreen()),
    );
  }

  void _openPurchases() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UploadBillScreen()),
    );
  }

  void _openPayProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PayProfileScreen(
          onOpenContactUs: () {
            Navigator.pop(context);
            showTalkToExpertDialog(context);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: AppDrawer(
        onNavigateHome: () => setState(() => _selectedIndex = 0),
        onOpenBusinessProfile: _openBusinessProfile,
        onOpenPartyList: _openPartyList,
        onOpenContactUs: () => showTalkToExpertDialog(context),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeTab(
            onOpenDrawer: () => _scaffoldKey.currentState?.openDrawer(),
            onCreateInvoice: _openCreateInvoice,
            onOpenInvoices: _openInvoices,
            onOpenQuotations: _openQuotations,
            onOpenPurchases: _openPurchases,
            onOpenBusinessProfile: _openBusinessProfile,
          ),
          GimBooksPayTab(
            onOpenProfile: _openPayProfile,
            onCreateInvoice: _openCreateInvoice,
          ),
          SettingsTab(
            onOpenBusinessProfile: _openBusinessProfile,
            onOpenContactUs: () => showTalkToExpertDialog(context),
          ),
          const ContactUsTab(),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _openCreateInvoice,
              backgroundColor: AppColors.primaryGold,
              foregroundColor: AppColors.textPrimary,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              icon: const Icon(Icons.edit_square, size: 19),
              label: const Text(
                'Create Invoice',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}
