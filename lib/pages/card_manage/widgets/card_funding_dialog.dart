import 'package:flutter/material.dart';
import 'package:finance_app/models/card_model.dart';

class CardFundingDialog extends StatefulWidget {
  final ManagedCard card;
  final Function(double) onFundingConfirmed;

  const CardFundingDialog({
    super.key,
    required this.card,
    required this.onFundingConfirmed,
  });

  @override
  State<CardFundingDialog> createState() => _CardFundingDialogState();
}

class _CardFundingDialogState extends State<CardFundingDialog> {
  late TextEditingController amountController;

  @override
  void initState() {
    super.initState();
    amountController = TextEditingController();
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void _confirmFunding() {
    final amount = double.tryParse(amountController.text);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer un montant valide')),
      );
      return;
    }

    widget.onFundingConfirmed(amount);
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Approvisionnement de ${amount.toStringAsFixed(0)} XOF confirmé',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Approvisionner la carte'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Informations actuelles
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Solde actuel: ${widget.card.balance.toStringAsFixed(0)} XOF',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Limite mensuelle: ${widget.card.monthlyRemainingLimit.toStringAsFixed(0)} XOF',
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Champ d'entrée
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Montant d\'approvisionnement',
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // Chips suggérés
            const Text(
              'Montants suggérés:',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [5000, 10000, 25000, 50000]
                  .map(
                    (amount) => ActionChip(
                      onPressed: () {
                        amountController.text = amount.toString();
                        setState(() {});
                      },
                      label: Text('$amount XOF'),
                      backgroundColor: Colors.blue[50],
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),

            // Résumé
            if (amountController.text.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Nouveau solde:'),
                    Text(
                      '${(widget.card.balance + (double.tryParse(amountController.text) ?? 0)).toStringAsFixed(0)} XOF',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: amountController.text.isEmpty ? null : _confirmFunding,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A73E8),
            foregroundColor: Colors.white,
          ),
          child: const Text('Approvisionner'),
        ),
      ],
    );
  }
}





