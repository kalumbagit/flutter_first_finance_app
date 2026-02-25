import 'package:finance_app/pages/card_manage/page_card.dart';
import 'package:finance_app/pages/account/account_manage.dart';
import 'package:finance_app/pages/profile/profile_page.dart';
import 'package:finance_app/pages/dashboard/dashboard_page.dart';

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

import 'package:finance_app/ui/menu_botom.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  bool _showBottomBar = true;

  final ScrollController _scrollController = ScrollController();

  // 👇 On transforme en getter
  List<Widget> get _pages => [
    DashboardPage(scrollController: _scrollController), // ✅ page par défaut
    CardManagePage(),
    AccountManager(),
    ProfilePage(),
  ];

  double _lastOffset =
      0; // Pour suivre la position précédente du scroll des pages

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge, overlays: []);

    _scrollController.addListener(() {
      final currentOffset = _scrollController.offset;

      if (currentOffset > _lastOffset && _showBottomBar) {
        // Scroll vers le bas
        setState(() => _showBottomBar = false);
      } else if (currentOffset < _lastOffset && !_showBottomBar) {
        // Scroll vers le haut
        setState(() => _showBottomBar = true);
      }

      _lastOffset = currentOffset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = _showBottomBar
        ? 0.0
        : MediaQuery.of(context).padding.bottom;

    return Scaffold(
      // 👇 pas de SafeArea ici
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages.map((page) {
          return SafeArea(
            top: true, // protège le haut (status bar)
            bottom: false, // on gère le bas avec bottomPadding
            child: Padding(
              padding: EdgeInsets.only(bottom: bottomPadding),
              child: page,
            ),
          );
        }).toList(),
      ),
      bottomNavigationBar: AnimatedContainer(
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
        height: _showBottomBar
            ? kBottomNavigationBarHeight + MediaQuery.of(context).padding.bottom
            : 0,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 700),
          opacity: _showBottomBar ? 1 : 0,
          child: SafeArea(
            top: false,
            child: IOSAndroidBottomBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
            ),
          ),
        ),
      ),
    );
  }
}
