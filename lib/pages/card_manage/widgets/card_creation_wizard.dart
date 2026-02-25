import 'package:flutter/material.dart';
import 'package:finance_app/models/card_model.dart';
import 'package:finance_app/ui/card.dart' show CreditCard, CardBrand;

class CardCreationWizard extends StatefulWidget {
  final Function(CardCreationData) onCardCreated;

  const CardCreationWizard({super.key, required this.onCardCreated});

  @override
  State<CardCreationWizard> createState() => _CardCreationWizardState();
}

class _CardCreationWizardState extends State<CardCreationWizard> {
  int currentStep = 0;
  late TextEditingController fundingController;
  late TextEditingController nameController;
  late CardBrand selectedBrand;
  late CardCategory selectedCategory;

  @override
  void initState() {
    super.initState();
    fundingController = TextEditingController();
    nameController = TextEditingController();
    selectedBrand = CardBrand.visa;
    selectedCategory = CardCategory.classic;
  }

  @override
  void dispose() {
    fundingController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Contrainte de largeur pour éviter le crash "Infinite Width"
      constraints: const BoxConstraints(maxWidth: 500, maxHeight: 700),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header "Soft"
          Row(
            children: [
              Text(
                'Nouvelle Carte',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const Spacer(),
              IconButton.filledTonal(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, size: 18),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Indicateur de progression segmenté
          _buildSegmentedProgress(),
          const SizedBox(height: 32),

          // Contenu avec transition douce
          Flexible(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.05, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey<int>(currentStep),
                child: _getStepContent(),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Barre d'actions
          Row(
            children: [
              if (currentStep > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => currentStep--),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: Colors.grey[300]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Précédent',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ),
              if (currentStep > 0) const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: _handleNext,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1A1F71),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    currentStep < 4 ? 'Suivant' : 'Confirmer la création',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- WIDGETS DE STRUCTURE ---

  Widget _buildSegmentedProgress() {
    return Row(
      children: List.generate(5, (index) {
        bool isActive = index <= currentStep;
        return Expanded(
          child: Container(
            height: 4,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: isActive ? const Color(0xFF1A1F71) : Colors.grey[200],
            ),
          ),
        );
      }),
    );
  }

  Widget _getStepContent() {
    switch (currentStep) {
      case 0:
        return _buildStepFunding();
      case 1:
        return _buildStepBrand();
      case 2:
        return _buildStepCategory();
      case 3:
        return _buildStepName();
      case 4:
        return _buildStepReview();
      default:
        return const SizedBox.shrink();
    }
  }

  // --- ÉTAPES ---

  Widget _buildStepFunding() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _stepTitle(
          'Montant initial',
          'Définissez le premier dépôt sur votre carte.',
        ),
        const SizedBox(height: 24),
        TextField(
          controller: fundingController,
          keyboardType: TextInputType.number,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            hintText: '0',
            suffixText: 'XOF',
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: [5000, 10000, 25000, 50000]
              .map(
                (amt) => ActionChip(
                  label: Text('${amt ~/ 1000}k'),
                  onPressed: () =>
                      setState(() => fundingController.text = amt.toString()),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  backgroundColor: Colors.white,
                  side: BorderSide(color: Colors.grey[200]!),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildStepBrand() {
    return Column(
      children: [
        _stepTitle('Réseau', 'Choisissez le fournisseur de services.'),
        const SizedBox(height: 24),
        Row(
          children: [
            _brandSelector('Visa', CardBrand.visa, Icons.credit_card),
            const SizedBox(width: 16),
            _brandSelector('Mastercard', CardBrand.mastercard, Icons.payments),
          ],
        ),
      ],
    );
  }

  Widget _brandSelector(String label, CardBrand brand, IconData icon) {
    bool isSelected = selectedBrand == brand;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedBrand = brand),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF1A1F71).withOpacity(0.05)
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? const Color(0xFF1A1F71) : Colors.grey[200]!,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? const Color(0xFF1A1F71) : Colors.grey,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? const Color(0xFF1A1F71)
                      : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCategory() {
    return ListView(
      shrinkWrap: true,
      children: [
        _stepTitle('Offre', 'Sélectionnez les avantages de votre carte.'),
        const SizedBox(height: 16),
        ...CardCategory.values.map((cat) {
          bool isSelected = selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RadioListTile<CardCategory>(
              value: cat,
              groupValue: selectedCategory,
              onChanged: (v) => setState(() => selectedCategory = v!),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isSelected
                      ? const Color(0xFF1A1F71)
                      : Colors.grey[200]!,
                ),
              ),
              selected: isSelected,
              title: Text(
                cat.label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                cat.monthlyLimitText,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildStepName() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _stepTitle('Personnalisation', 'Le nom qui sera gravé sur la carte.'),
        const SizedBox(height: 24),
        TextField(
          controller: nameController,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            hintText: 'NOM DU TITULAIRE',
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            prefixIcon: const Icon(Icons.person_outline),
          ),
        ),
      ],
    );
  }

  Widget _buildStepReview() {
    final double amount = double.tryParse(fundingController.text) ?? 0;
    return SingleChildScrollView(
      child: Column(
        children: [
          _stepTitle(
            'Vérification',
            'Vérifiez les informations avant confirmation.',
          ),
          const SizedBox(height: 20),
          Transform.scale(
            scale: 0.9,
            child: CreditCard(
              cardNumber: '**** **** **** 0000',
              cardHolder: nameController.text.toUpperCase(),
              expiryDate: '12/29',
              brand: selectedBrand,
              gradientColors: [
                selectedCategory.primaryColor,
                selectedCategory.secondaryColor,
              ],
            ),
          ),
          const SizedBox(height: 20),
          _reviewRow('Approvisionnement', '${amount.toStringAsFixed(0)} XOF'),
          _reviewRow('Type de carte', selectedCategory.label),
          _reviewRow(
            'Réseau',
            selectedBrand == CardBrand.visa ? 'Visa' : 'Mastercard',
          ),
        ],
      ),
    );
  }

  // --- HELPERS ---

  Widget _stepTitle(String title, String sub) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(sub, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
      ],
    );
  }

  Widget _reviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _handleNext() {
    if (currentStep == 0 && fundingController.text.isEmpty) return;
    if (currentStep == 3 && nameController.text.isEmpty) return;

    if (currentStep < 4) {
      setState(() => currentStep++);
    } else {
      _createCard();
    }
  }

  void _createCard() {
    final amount = double.tryParse(fundingController.text) ?? 0;
    widget.onCardCreated(
      CardCreationData(
        fundingAmount: amount,
        brand: selectedBrand,
        category: selectedCategory,
        cardHolder: nameController.text,
      ),
    );
  }
}
