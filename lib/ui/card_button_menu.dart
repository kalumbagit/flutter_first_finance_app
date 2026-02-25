import 'package:flutter/material.dart';

class ButtonMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const ButtonMenuItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.transparent, // Fond transparent pour un look épuré
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // --- Conteneur de l'icône (Le "Soft" Design) ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.primary.withValues(
                  alpha: 0.08,
                ), // Voile de couleur très léger
                shape: BoxShape.circle, // Ou BorderRadius.circular(16)
              ),
              child: Icon(
                icon,
                size: 28,
                color: colors.primary, // Couleur vive sur fond pâle
              ),
            ),

            const SizedBox(height: 12),

            // --- Label (Le "Pro" Design) ---
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600, // Un peu plus gras pour Poppins
                color: colors.onSurface.withValues(alpha: 0.8),
                letterSpacing:
                    -0.3, // Resserre légèrement pour le style premium
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CardButtonMenu extends StatelessWidget {
  final List<ButtonMenuItem> items;

  const CardButtonMenu({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      // On utilise un padding interne généreux pour le "souffle" du design
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          28,
        ), // Plus arrondi pour le look Soft
        border: Border.all(
          color: colors.outline.withValues(alpha: 0.05),
        ), // Bordure quasi invisible
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.03,
            ), // Ombre ultra légère (Soft UI)
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calcul dynamique du nombre de colonnes selon la largeur
          int crossAxisCount = 3;
          if (constraints.maxWidth < 300) crossAxisCount = 2;
          if (constraints.maxWidth > 600) crossAxisCount = 4;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              // On ajuste le ratio pour que le bouton (Icône + Texte) ne soit pas écrasé
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) => items[index],
          );
        },
      ),
    );
  }
}
