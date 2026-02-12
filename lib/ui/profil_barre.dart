import 'package:flutter/material.dart';

class ProfilBarre extends StatelessWidget {
  const ProfilBarre({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          // Texte à gauche
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Welcome back',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                Text(
                  'Hi! John Doe',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Groupe avatar + icône aligné à droite
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundImage: AssetImage('profil/man.png'),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.notifications_outlined,
                color: Colors.grey.shade600,
                size: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
