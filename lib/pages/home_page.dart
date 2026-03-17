import 'package:flutter/material.dart';
import '../widgets/saldo_card.dart';
import '../widgets/quick_menu.dart';
import '../widgets/menu_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF8e2de2),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Header (Gradient + Profile)
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: 220,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF8e2de2), Color(0xFF4a00e0)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(25, 60, 25, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.white24,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text(
                                'Halo,',
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                              ),
                              Text(
                                'User GOPEY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_outlined, color: Colors.white, size: 28),
                      ),
                    ],
                  ),
                ),
                // 2. Saldo Card (Floating)
                const Positioned(
                  bottom: -45,
                  child: SaldoCard(),
                ),
              ],
            ),
            const SizedBox(height: 65),

            // 3. Quick Menu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  QuickMenu(icon: Icons.send, label: 'Transfer', color: Color(0xFF2193b0)),
                  QuickMenu(icon: Icons.qr_code_scanner, label: 'QRIS', color: Color(0xFFeb3349)),
                  QuickMenu(icon: Icons.add_circle_outline, label: 'Top Up', color: Color(0xFF1fa2ff)),
                  QuickMenu(icon: Icons.payment, label: 'Bayar', color: Color(0xFF8e2de2)),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // 4. Menu Layanan (Grid)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Layanan Kami',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.85,
                    children: const [
                      MenuItem(icon: Icons.phone_android, label: 'Pulsa', color: Colors.blue),
                      MenuItem(icon: Icons.electric_bolt, label: 'PLN', color: Colors.orange),
                      MenuItem(icon: Icons.health_and_safety, label: 'BPJS', color: Colors.green),
                      MenuItem(icon: Icons.wifi, label: 'Internet', color: Colors.red),
                      MenuItem(icon: Icons.tv, label: 'TV Kabel', color: Colors.purple),
                      MenuItem(icon: Icons.credit_card, label: 'E-Money', color: Colors.teal),
                      MenuItem(icon: Icons.confirmation_number, label: 'Tiket', color: Colors.pink),
                      MenuItem(icon: Icons.volunteer_activism, label: 'Donasi', color: Colors.brown),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // 5. Banner Promo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFee0979), Color(0xFFff6a00)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -20,
                      top: -10,
                      child: Icon(Icons.card_giftcard, size: 140, color: Colors.white.withOpacity(0.2)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Promo Cashback 50%',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Khusus pembayaran QRIS hari ini!',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
