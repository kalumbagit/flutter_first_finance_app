import 'package:flutter/material.dart';
import 'package:finance_app/models/card_model.dart';
import 'package:finance_app/ui/card.dart';

class CardListView extends StatelessWidget {
  final List<ManagedCard> cards;
  final VoidCallback onAddCard;
  final Function(ManagedCard) onCardTap;
  final Function(ManagedCard) onCardDelete;
  final Function(ManagedCard) onCardFunding;

  const CardListView({
    super.key,
    required this.cards,
    required this.onAddCard,
    required this.onCardTap,
    required this.onCardDelete,
    required this.onCardFunding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // En-tête fixe pour un look "App" pro
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mes Cartes',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1A1F71),
                ),
              ),
              IconButton.filledTonal(
                onPressed: onAddCard,
                icon: const Icon(Icons.add, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFF1A1F71).withOpacity(0.1),
                  foregroundColor: const Color(0xFF1A1F71),
                ),
              ),
            ],
          ),
        ),

        // Liste des cartes
        Expanded(
          child: cards.isEmpty
              ? _buildEmptyState(context)
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  physics: const BouncingScrollPhysics(),
                  itemCount: cards.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 24),
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return _CardItem(
                      card: card,
                      onTap: () => onCardTap(card),
                      onDelete: () => onCardDelete(card),
                      onFunding: () => onCardFunding(card),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.credit_card_off_outlined,
            size: 60,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Aucune carte active',
            style: TextStyle(
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          TextButton(
            onPressed: onAddCard,
            child: const Text('Créer votre première carte'),
          ),
        ],
      ),
    );
  }
}

// ... (garder les imports et le début de CardListView)

class _CardItem extends StatelessWidget {
  final ManagedCard card;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onFunding;

  const _CardItem({
    required this.card,
    required this.onTap,
    required this.onDelete,
    required this.onFunding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Très important !
      children: [
        GestureDetector(
          onTap: onTap,
          child: CreditCard(
            cardNumber: card.cardNumber,
            cardHolder: card.cardHolder,
            expiryDate: card.expiryDate,
            brand: card.brand,
            gradientColors: [
              card.category.primaryColor,
              card.category.secondaryColor,
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              // On utilise Expanded pour que le texte prenne la place restante
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.category.label.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${card.balance.toStringAsFixed(0)} XOF',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // On appelle nos boutons ici sans largeur infinie
            _SmallIconButton(
              icon: Icons.add_rounded,
              color: Colors.green,
              onPressed: onFunding,
              label: "Recharger",
            ),
            const SizedBox(width: 8),
            _SmallIconButton(
              icon: Icons.delete_outline,
              color: Colors.redAccent,
              onPressed: onDelete,
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildProgressSection(card),
      ],
    );
  }

  Widget _buildProgressSection(ManagedCard card) {
    final bool isNearLimit = card.isMonthlyLimitNearReached;
    return Column(
      children: [
        Row(
          children: [
            const Text(
              'Usage mensuel',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const Spacer(),
            Text(
              '${(card.monthlyLimitPercentage * 100).toInt()}%',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isNearLimit ? Colors.orange : Colors.blue[700],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: card.monthlyLimitPercentage,
            minHeight: 4,
            backgroundColor: Colors.grey[100],
            valueColor: AlwaysStoppedAnimation(
              isNearLimit ? Colors.orange : const Color(0xFF1A1F71),
            ),
          ),
        ),
      ],
    );
  }
}

class _SmallIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  final String? label;

  const _SmallIconButton({
    required this.icon,
    required this.color,
    required this.onPressed,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    if (label != null) {
      return ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: Text(
          label!,
          style: const TextStyle(fontSize: 12),
          overflow: TextOverflow.ellipsis, // Sécurité anti-débordement
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          // AJOUTER CECI : Empêche le bouton de demander l'infini
          minimumSize: const Size(0, 40),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
    } else {
      // Version icône seule (Delete)
      return IconButton.filledTonal(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        visualDensity: VisualDensity.compact, // Rend le bouton plus étroit
        style: IconButton.styleFrom(
          foregroundColor: color,
          backgroundColor: color.withOpacity(0.1),
        ),
      );
    }
  }
}
