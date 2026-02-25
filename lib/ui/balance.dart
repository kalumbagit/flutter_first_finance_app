import 'package:flutter/material.dart';
import 'package:finance_app/pages/card_manage/page_card.dart';
import 'package:finance_app/pages/account/account_manage.dart';

class BalanceBare extends StatefulWidget {
  final String balance; // Injection du prix depuis l'extérieur

  const BalanceBare({super.key, required this.balance});

  @override
  State<BalanceBare> createState() => _BalanceBareState();
}

class _BalanceBareState extends State<BalanceBare> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() => _isVisible = !_isVisible);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // --- Section Solde ---
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Wallet Balance',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      _isVisible ? widget.balance : '••••••••',
                      style: const TextStyle(
                        fontSize: 20, // Plus grand pour la visibilité
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: _toggleVisibility,
                      child: Icon(
                        _isVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 18,
                        color: colors.primary.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --- Section Actions ---
          Row(
            children: [
              _buildCompactAction(
                icon: Icons.add_rounded,
                // Utilisation de MaterialPageRoute pour naviguer vers le widget
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CardManagePage(),
                  ),
                ),
                color: colors.primary,
              ),
              const SizedBox(width: 12),
              _buildCompactAction(
                icon: Icons.arrow_outward_rounded,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AccountManager(),
                  ),
                ),
                color: Colors.black,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget interne pour les boutons d'action épurés
  Widget _buildCompactAction({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08), // Soft Background
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}
