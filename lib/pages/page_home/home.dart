import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../../ui/profil_barre.dart';
import '../../ui/balance.dart';
import '../../ui/card.dart';
import '../../ui/card_button_menu.dart';
import '../../ui/menu_botom.dart';
import '../../ui/indicateur_pagination.dart';
import '../../ui/analytique.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _controller = PageController(viewportFraction: 0.80);

  final ScrollController _scrollController = ScrollController();

  int _currentIndex = 0;
  bool _showBottomBar = true;

  @override
  void initState() {
    super.initState();

    // Cacher la barre système au démarrage
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge, // ou immersiveSticky
      overlays: [], // <-- vide = barre cachée
    );

    // Écoute le scroll pour montrer/cacher le BottomBar
    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        // scroll vers le bas
        if (_showBottomBar) setState(() => _showBottomBar = false);
      } else if (_scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {
        // scroll vers le haut
        if (!_showBottomBar) setState(() => _showBottomBar = true);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              const ProfilBarre(),
              const SizedBox(height: 14),
              const BalanceBare(),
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

              // 🔘 Dots indicator
              DotsIndicator(count: 3, index: _currentIndex),

              const SizedBox(height: 20),

              CardButtonMenu(
                items: [
                  ButtonMenuItem(
                    icon: Icons.sync_alt,
                    label: 'Transfer',
                    onPressed: () {
                      // logique transfert
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'Deposit',
                    onPressed: () {
                      // logique dépôt
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.trending_up,
                    label: 'Invest',
                    onPressed: () {
                      // logique investissement
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.security,
                    label: 'Protection',
                    onPressed: () {
                      // logique sécurité
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.receipt_long,
                    label: 'E-Statement',
                    onPressed: () {
                      // logique relevés
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.smart_toy_outlined,
                    label: 'AI Menu',
                    onPressed: () {
                      // logique assistant AI
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.add_card_outlined,
                    label: 'Create Card',
                    onPressed: () {
                      // logique assistant AI
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.bar_chart_outlined,
                    label: 'Statistics',
                    onPressed: () {
                      // logique assistant AI
                    },
                  ),
                  ButtonMenuItem(
                    icon: Icons.business_outlined,
                    label: 'about us',
                    onPressed: () {
                      // logique assistant AI
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              AnalytiquePage(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _showBottomBar
          ? Builder(
              builder: (context) {
                final bottomPadding = MediaQuery.of(context).padding.bottom;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutCubic,
                  transform: Matrix4.translationValues(
                    0,
                    _showBottomBar ? 0 : 50,
                    0,
                  ),

                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: _showBottomBar ? 1 : 0,
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom:
                            bottomPadding, // 👈 soulève au-dessus du menu système
                      ),
                      child: IOSAndroidBottomBar(),
                    ),
                  ),
                );
              },
            )
          : null,
    );
  }
}
