import 'package:flutter/material.dart';

class IOSAndroidBottomBar extends StatefulWidget {
  const IOSAndroidBottomBar({super.key});
  @override
  State<IOSAndroidBottomBar> createState() => _IOSAndroidBottomBarState();
}

class _IOSAndroidBottomBarState extends State<IOSAndroidBottomBar> {
  int _selectedIndex = 0;

  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.credit_card_outlined,
    Icons.bar_chart_outlined,
    Icons.receipt_long_outlined,
    Icons.account_circle_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: colors.primary,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_icons.length, (index) {
          bool isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(
                horizontal: isSelected ? 4 : 0,
                vertical: isSelected ? 4 : 0,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.secondary.withValues(alpha: 0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                _icons[index],
                color: isSelected ? colors.secondary : colors.onPrimary,
                size: isSelected ? 30 : 26,
              ),
            ),
          );
        }),
      ),
    );
  }
}
