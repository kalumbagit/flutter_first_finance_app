import 'package:flutter/material.dart';

class BalanceBare extends StatefulWidget {
  const BalanceBare({super.key});

  @override
  State<BalanceBare> createState() => _BalanceBareState();
}

class _BalanceBareState extends State<BalanceBare> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: colors.surface, // fond léger
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🏦 Solde + œil
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _isVisible ? '\$ 1,250,290.2357' : '***********',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: _toggleVisibility,
                      borderRadius: BorderRadius.circular(20),
                      child: Icon(
                        _isVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 16,
                        color: colors.primary,
                        weight: 900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Wallet Balance',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),

          // 🟦 Groupe d’actions à droite
          Row(
            children: [
              _ActionButton(
                icon: Icons.monetization_on_outlined,
                label: 'Top Up',
                color: colors.primary,
                onPressed: () {},
              ),
              const SizedBox(width: 12),
              _ActionButton(
                icon: Icons.home_work_sharp,
                label: 'Withdraw',
                color: colors.primary,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 💡 Composant réutilisable pour les boutons avec icône et label
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 30, // 🔽 taille globale réduite
          height: 30,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: IconButton(
            padding: EdgeInsets.zero, // 🔑 enlève le padding par défaut
            constraints:
                const BoxConstraints(), // 🔑 évite l’agrandissement auto
            icon: Icon(icon),
            iconSize: 18, // icône plus petite
            color: Colors.white,
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}
