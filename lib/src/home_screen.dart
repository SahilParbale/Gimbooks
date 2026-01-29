import 'package:flutter/material.dart';
import 'widgets/option_item.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/top_summary_card.dart';
import 'widgets/quick_action_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _options = [
    {
      'label': 'Digital Signature',
      'icon': Icons.edit_document,
      'color': Colors.green,
      'bg': Colors.green.shade50,
      'isNew': true,
    },
    {
      'label': 'Inventory',
      'icon': Icons.inventory_2,
      'color': Colors.blue,
      'bg': Colors.blue.shade50,
    },
    {
      'label': 'Ledgers',
      'icon': Icons.book,
      'color': Colors.orange,
      'bg': Colors.orange.shade50,
    },
    {
      'label': 'Reports',
      'icon': Icons.description,
      'color': Colors.green,
      'bg': Colors.green.shade50,
    },
    {
      'label': 'Expenses',
      'icon': Icons.account_balance_wallet,
      'color': Colors.blue,
      'bg': Colors.blue.shade50,
    },
    {
      'label': 'Refund Voucher',
      'icon': Icons.receipt_long,
      'color': Colors.pink,
      'bg': Colors.pink.shade50,
    },
    {
      'label': 'Purchase Orders',
      'icon': Icons.shopping_cart,
      'color': Colors.orange,
      'bg': Colors.orange.shade50,
    },
    {
      'label': 'GSTR Filing',
      'icon': Icons.upload_file,
      'color': Colors.blue,
      'bg': Colors.blue.shade50,
    },
    {
      'label': 'Export Invoice',
      'icon': Icons.public,
      'color': Colors.blue,
      'bg': Colors.blue.shade50,
      'isNew': true,
    },
    {
      'label': 'E-Invoice QR Scanner',
      'icon': Icons.qr_code_scanner,
      'color': Colors.indigo,
      'bg': Colors.indigo.shade50,
    },
    {
      'label': 'TDS',
      'icon': Icons.money_off,
      'color': Colors.grey,
      'bg': Colors.grey.shade200,
    },
    {
      'label': 'Festive Greetings',
      'icon': Icons.celebration,
      'color': Colors.blue,
      'bg': Colors.blue.shade50,
    },
    {
      'label': 'HSN/SAC Finder',
      'icon': Icons.search,
      'color': Colors.red,
      'bg': Colors.red.shade50,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light grey background
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD700), // Yellow
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Company',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Unregistered',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_square, color: Colors.black),
            label: const Text(
              'Create Invoice',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Extension and Top Summary Cards
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 60,
                  color: const Color(0xFFFFD700),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      TopSummaryCard(
                        label: 'Invoices',
                        icon: Icons.receipt,
                        iconColor: Colors.orange,
                        iconBgColor: Colors.orange.shade50,
                        onTap: () {},
                      ),
                      const SizedBox(width: 8),
                      TopSummaryCard(
                        label: 'Quotations',
                        icon: Icons.description,
                        iconColor: Colors.teal,
                        iconBgColor: Colors.teal.shade50,
                        onTap: () {},
                      ),
                      const SizedBox(width: 8),
                      TopSummaryCard(
                        label: 'Purchases',
                        icon: Icons.shopping_bag,
                        iconColor: Colors.blueGrey,
                        iconBgColor: Colors.blueGrey.shade50,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Quick Actions Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Quick Actions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 4,
                        childAspectRatio: 0.7,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 8,
                        children: [
                          QuickActionItem(
                            label: 'e-Invoice',
                            icon: Icons.qr_code,
                            iconColor: Colors.purple,
                            backgroundColor: Colors.purple.shade50,
                          ),
                          QuickActionItem(
                            label: 'e-Way Bills',
                            icon: Icons.local_shipping,
                            iconColor: Colors.blue,
                            backgroundColor: Colors.blue.shade50,
                          ),
                          QuickActionItem(
                            label: 'Proforma Invoices',
                            icon: Icons.receipt_long,
                            iconColor: Colors.brown,
                            backgroundColor: Colors.brown.shade50,
                          ),
                          QuickActionItem(
                            label: 'Payment Receipts',
                            icon: Icons.payment,
                            iconColor: Colors.red,
                            backgroundColor: Colors.red.shade50,
                          ),
                          QuickActionItem(
                            label: 'Payments Made',
                            icon: Icons.outbox,
                            iconColor: Colors.orange,
                            backgroundColor: Colors.orange.shade50,
                          ),
                          QuickActionItem(
                            label: 'Debit Notes',
                            icon: Icons.note_add,
                            iconColor: Colors.teal,
                            backgroundColor: Colors.teal.shade50,
                          ),
                          QuickActionItem(
                            label: 'Credit Notes',
                            icon: Icons.note,
                            iconColor: Colors.green,
                            backgroundColor: Colors.green.shade50,
                          ),
                          QuickActionItem(
                            label: 'Delivery Challans',
                            icon: Icons.description,
                            iconColor: Colors.blue,
                            backgroundColor: Colors.blue.shade50,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // More Options Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'More Options',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: _options.length,
                        itemBuilder: (context, index) {
                          final option = _options[index];
                          return OptionItem(
                            label: option['label'],
                            icon: option['icon'],
                            iconColor: option['color'],
                            backgroundColor: option['bg'],
                            isNew: option['isNew'] ?? false,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Banner Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700),
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: NetworkImage('https://via.placeholder.com/300x100'), // Placeholder for banner bg
                    fit: BoxFit.cover,
                    opacity: 0.2,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'GimBooks',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Credit Card to\nBank Account',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text('in seconds'),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.edit_square, color: Colors.black),
                            label: const Text(
                              'Create Invoice',
                              style: TextStyle(color: Colors.black),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFE082),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Placeholder for phone image
                    Container(
                      width: 80,
                      height: 120,
                      color: Colors.black12,
                      child: const Center(child: Icon(Icons.phone_android)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
