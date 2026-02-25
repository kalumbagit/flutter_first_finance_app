import 'package:flutter/material.dart';

class IOSAndroidBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const IOSAndroidBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final List<IconData> icons = [
      Icons.home_outlined,
      Icons.credit_card_outlined,
      Icons.account_balance_wallet,
      Icons.account_circle_outlined,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 16),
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
        children: List.generate(icons.length, (index) {
          final bool isSelected = currentIndex == index;

          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(
                horizontal: isSelected ? 4 : 0,
                vertical: isSelected ? 4 : 0,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.onPrimary.withValues(alpha: 0.9)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icons[index],
                color: isSelected ? colors.primary : colors.onPrimary,
                size: isSelected ? 35 : 26,
              ),
            ),
          );
        }),
      ),
    );
  }
}
