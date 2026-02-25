import 'package:finance_app/pages/transfert/transfert.dart';
import 'package:flutter/material.dart';

import '../../ui/profil_barre.dart';
import '../../ui/balance.dart';
import '../../ui/card.dart';
import '../../ui/card_button_menu.dart';
import '../../ui/indicateur_pagination.dart';
import '../../ui/analytique.dart';

class DashboardPage extends StatefulWidget {
  final ScrollController scrollController;

  const DashboardPage({super.key, required this.scrollController});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final PageController _controller = PageController(viewportFraction: 0.80);

  int _currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController, // ✅ ON UTILISE CELUI DU PARENT
      child: Column(
        children: [
          const ProfilBarre(
            userName: "alumbo franck",
            profileImage: "assets/profil/man.png",
            unreadNotifications: 3,
          ),
          const BalanceBare(balance: "10000"),
          const SizedBox(height: 20),

          // 💳 Slider de cartes
          SizedBox(
            height: 180,
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: CreditCard(
                    brand: CardBrand.visa,
                    cardNumber: '4532 1234 5678 9018',
                    cardHolder: 'John Doe',
                    expiryDate: '12/25',
                    gradientColors: [Colors.blue, Colors.purple],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: CreditCard(
                    brand: CardBrand.visa,
                    cardNumber: '**** **** **** 1234',
                    cardHolder: 'John Doe',
                    expiryDate: '12/24',
                    gradientColors: [Colors.blue, Colors.cyanAccent],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: CreditCard(
                    brand: CardBrand.mastercard,
                    cardNumber: '**** **** **** 5678',
                    cardHolder: 'Jane Smith',
                    expiryDate: '11/23',
                    gradientColors: [Colors.purple, Colors.pinkAccent],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Ici tu avais count: 2 alors qu’il y a 3 cartes
          DotsIndicator(count: 3, index: _currentIndex),

          const SizedBox(height: 20),

          CardButtonMenu(
            items: [
              ButtonMenuItem(
                icon: Icons.sync_alt,
                label: 'Transfer',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TransfertsPage(),
                    ),
                  );
                },
              ),
              ButtonMenuItem(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Deposit',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.trending_up,
                label: 'Invest',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.security,
                label: 'Protection',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.receipt_long,
                label: 'E-Statement',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.smart_toy_outlined,
                label: 'AI Menu',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.add_card_outlined,
                label: 'Create Card',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.bar_chart_outlined,
                label: 'Statistics',
                onPressed: () {},
              ),
              ButtonMenuItem(
                icon: Icons.business_outlined,
                label: 'About us',
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 10),
          const AnalytiquePage(),
        ],
      ),
    );
  }
}
