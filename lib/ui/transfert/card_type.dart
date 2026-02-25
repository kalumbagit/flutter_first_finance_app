import 'package:finance_app/models/model.dart';
import 'package:flutter/material.dart';

class CardTypeListe extends StatefulWidget {
  final String title;
  final List<CardInfo> cards;
  final CardInfo? initialCard; // ✅ nullable
  final ValueChanged<CardInfo>? onChanged;

  const CardTypeListe({
    super.key,
    this.title = "Source of fund",
    required this.cards,
    this.initialCard,
    this.onChanged,
  });

  @override
  State<CardTypeListe> createState() => _CardTypeListeState();
}

class _CardTypeListeState extends State<CardTypeListe> {
  CardInfo? selectedCard;

  @override
  void initState() {
    super.initState();

    // ✅ Sécurité maximale
    selectedCard =
        widget.initialCard ??
        (widget.cards.isNotEmpty ? widget.cards.first : null);

    // 🔥 sync avec parent dès le début
    if (selectedCard != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onChanged?.call(selectedCard!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (widget.cards.isEmpty) {
      return const Text("Aucune carte disponible");
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outline.withValues(alpha: .2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🔹 Infos carte
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  color: colors.onSurfaceVariant.withValues(alpha: .5),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                selectedCard?.cardType ?? "Aucune carte",
                style: TextStyle(
                  color: colors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // 🔹 Dropdown
          DropdownButtonHideUnderline(
            child: DropdownButton<CardInfo>(
              value: selectedCard,
              hint: const Text("Choisir"),
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: colors.onSurfaceVariant,
              ),
              items: widget.cards.map((card) {
                return DropdownMenuItem<CardInfo>(
                  value: card,
                  child: Text(
                    card.cardNumber,
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedCard = value;
                  });

                  widget.onChanged?.call(value);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
