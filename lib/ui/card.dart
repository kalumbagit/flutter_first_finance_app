import 'package:flutter/material.dart';

enum CardBrand { visa, mastercard }

class CreditCard extends StatelessWidget {
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final CardBrand brand;
  final List<Color> gradientColors;

  const CreditCard({
    super.key,
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.brand,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // On enlève la hauteur fixe et l'AspectRatio ici pour laisser le parent décider
      // mais on met un padding interne pour garder la forme
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize:
            MainAxisSize.min, // S'adapte au contenu pour éviter l'overflow
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.contactless, color: Colors.white, size: 28),
              _buildBrandLogo(),
            ],
          ),
          const SizedBox(height: 20), // Espacement fixe plus petit
          Text(
            cardNumber,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _InfoColumn(label: 'HOLDER', value: cardHolder),
              _InfoColumn(label: 'EXPIRES', value: expiryDate),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandLogo() {
    if (brand == CardBrand.visa) {
      return const Text(
        'VISA',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
        ),
      );
    } else {
      return SizedBox(
        width: 35,
        child: Stack(
          children: [
            CircleAvatar(
              radius: 8,
              backgroundColor: Colors.red.withValues(alpha: 0.8),
            ),
            Positioned(
              left: 10,
              child: CircleAvatar(
                radius: 8,
                backgroundColor: Colors.orange.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      );
    }
  }
}

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;
  const _InfoColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 9,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
