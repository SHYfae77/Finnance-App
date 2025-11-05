import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../widgets/atm_card.dart';
import '../widgets/grid_menu_item.dart';
import '../widgets/transaction_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // contoh data transaksi
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food', date: 'Yesterday'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel', date: 'Yesterday'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health', date: '2d ago'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event', date: '3d ago'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income', date: '1w ago'),
    ];

    // background image (opsional) — dipakai untuk efek seperti mockup
    const bgUrl =
        'https://images.unsplash.com/photo-1542751371-adc38448a05e?auto=format&fit=crop&w=1400&q=60';

    return Scaffold(
      // kita tidak pakai AppBar konvensional; desain seperti mockup
      body: SafeArea(
        child: Stack(
          children: [
            // background gradient + image overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF3B2A6F), Color(0xFF2E1E5E).withOpacity(0.9)],
                  ),
                ),
                child: Opacity(
                  opacity: 0.08,
                  child: Image.network(bgUrl, fit: BoxFit.cover),
                ),
              ),
            ),

            // Konten utama
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // besar judul seperti mockup
                  const SizedBox(height: 8),
                  const Text(
                    'Finance Mate',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // My Cards label
                  const Text(
                    'My Cards',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 12),

                  // Kartu horizontal
                  SizedBox(
                    height: 170,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        AtmCard(
                          bankName: 'Bank A',
                          cardNumber: '**** 2345',
                          balance: 'Rp12.500.000',
                          color1: Color(0xFF7B4FF7),
                          color2: Color(0xFFF28C18),
                          bankLogo:
                              'https://cdn-icons-png.flaticon.com/512/708/708367.png',
                        ),
                        AtmCard(
                          bankName: 'Bank B',
                          cardNumber: '**** 8765',
                          balance: 'Rp5.350.000',
                          color1: Color(0xFFF28C18),
                          color2: Color(0xFF7B4FF7),
                          bankLogo:
                              'https://cdn-icons-png.flaticon.com/512/808/808561.png',
                        ),
                        SizedBox(width: 8),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Quick Actions (kotak putih bulat di mockup)
                  const Text(
                    'Quick Actions',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    physics: const NeverScrollableScrollPhysics(),
                    children: const [
                      GridMenuItem(
                        iconUrl:
                            'https://cdn-icons-png.flaticon.com/512/2921/2921822.png',
                        label: 'Food',
                      ),
                      GridMenuItem(
                        iconUrl:
                            'https://cdn-icons-png.flaticon.com/512/201/201623.png',
                        label: 'Travel',
                      ),
                      GridMenuItem(
                        iconUrl:
                            'https://cdn-icons-png.flaticon.com/512/2966/2966484.png',
                        label: 'Health',
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Recent Transactions heading
                  const Text(
                    'Recent Transactions',
                    style: TextStyle(
                        color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  // Kartu putih besar berisi list transaksi (meniru mockup)
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: List.generate(transactions.length, (i) {
                        return TransactionItem(transaction: transactions[i]);
                      }),
                    ),
                  ),

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
