import 'package:flutter/material.dart';
import 'package:finance_app/models/card_model.dart';
import 'package:finance_app/pages/card_manage/widgets/card_list_view.dart';
import 'package:finance_app/pages/card_manage/widgets/card_creation_wizard.dart';
import 'package:finance_app/pages/card_manage/widgets/card_funding_dialog.dart';
import 'package:finance_app/ui/card.dart';

class CardManagePage extends StatefulWidget {
  const CardManagePage({super.key});

  @override
  State<CardManagePage> createState() => _CardManagePageState();
}

class _CardManagePageState extends State<CardManagePage> {
  late List<ManagedCard> cards = [];

  @override
  void initState() {
    super.initState();
    _initializeSampleCards();
  }

  void _initializeSampleCards() {
    cards = [
      ManagedCard(
        id: '1',
        cardNumber: '**** **** **** 4242',
        cardHolder: 'Alumbo Diallo',
        expiryDate: '12/27',
        brand: CardBrand.visa,
        category: CardCategory.premium,
        balance: 45000,
        monthlySpent: 12000,
        createdAt: DateTime.now().subtract(const Duration(days: 180)),
      ),
      ManagedCard(
        id: '2',
        cardNumber: '**** **** **** 8765',
        cardHolder: 'Alumbo Diallo',
        expiryDate: '08/26',
        brand: CardBrand.mastercard,
        category: CardCategory.classic,
        balance: 2500,
        monthlySpent: 3800,
        createdAt: DateTime.now().subtract(const Duration(days: 90)),
      ),
    ];
  }

  // --- LOGIQUE DE DIALOGUE (FIXED CRASH) ---
  void _showCardCreationWizard() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 450,
          ), // Fixe la largeur pour éviter l'infini
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CardCreationWizard(
              onCardCreated: (cardData) {
                _createCard(cardData);
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
    );
  }

  void _createCard(CardCreationData data) {
    final newCard = ManagedCard(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      cardNumber: _generateCardNumber(),
      cardHolder: data.cardHolder,
      expiryDate: _generateExpiryDate(),
      brand: data.brand,
      category: data.category,
      balance: data.fundingAmount,
      monthlySpent: 0,
      createdAt: DateTime.now(),
    );

    setState(() => cards.add(newCard));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Carte créée avec succès !'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Colors.green[700],
      ),
    );
  }

  void _deleteCard(ManagedCard card) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Supprimer la carte ?'),
        content: Text(
          'Cette action supprimera définitivement la carte se terminant par ${card.cardNumber.substring(card.cardNumber.length - 4)}.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler', style: TextStyle(color: Colors.grey[600])),
          ),
          FilledButton(
            onPressed: () {
              setState(() => cards.removeWhere((c) => c.id == card.id));
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  void _fundCard(ManagedCard card) {
    showDialog(
      context: context,
      builder: (context) => CardFundingDialog(
        card: card,
        onFundingConfirmed: (amount) {
          setState(() {
            final index = cards.indexWhere((c) => c.id == card.id);
            if (index != -1) {
              cards[index] = cards[index].copyWith(
                balance: cards[index].balance + amount,
              );
            }
          });
        },
      ),
    );
  }

  void _showCardDetails(ManagedCard card) {
    showModalBottomSheet(
      context: context,
      isScrollControlled:
          true, // Permet au contenu de s'adapter au clavier/écran
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) => _CardDetailsSheet(card: card),
    );
  }

  // --- HELPERS ---
  String _generateCardNumber() {
    final random = DateTime.now().millisecond;
    return '**** **** **** ${(random % 10000).toString().padLeft(4, '0')}';
  }

  String _generateExpiryDate() {
    final now = DateTime.now();
    return '${now.month.toString().padLeft(2, '0')}/${(now.year % 100 + 3).toString()}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB), // Fond doux
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/home', (route) => false),
        ),
        title: const Text(
          'Gestion des Cartes',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: CardListView(
        cards: cards,
        onAddCard: _showCardCreationWizard,
        onCardTap: _showCardDetails,
        onCardDelete: _deleteCard,
        onCardFunding: _fundCard,
      ),
    );
  }
}

class _CardDetailsSheet extends StatelessWidget {
  final ManagedCard card;
  const _CardDetailsSheet({required this.card});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        expand: false,
        builder: (_, controller) => ListView(
          controller: controller,
          children: [
            // Barre de saisie "Handle"
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 12, bottom: 20),
                height: 5,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Détails de la carte',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Section Solde (Soft Card)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[700]!, Colors.blue[500]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Solde actuel',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${card.balance.toStringAsFixed(0)} XOF',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            _buildSectionTitle('INFORMATIONS'),
            _buildDetailRow('Titulaire', card.cardHolder),
            _buildDetailRow('Numéro', card.cardNumber),
            _buildDetailRow('Expiration', card.expiryDate),
            _buildDetailRow(
              'Réseau',
              card.brand == CardBrand.visa ? 'Visa' : 'Mastercard',
            ),

            const SizedBox(height: 24),
            _buildSectionTitle('PLAFOND MENSUEL'),
            _buildDetailRow(
              'Utilisé',
              '${card.monthlySpent.toStringAsFixed(0)} XOF',
            ),
            _buildDetailRow(
              'Disponible',
              '${card.monthlyRemainingLimit.toStringAsFixed(0)} XOF',
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: card.monthlyLimitPercentage,
                minHeight: 10,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation(
                  card.isMonthlyLimitNearReached
                      ? Colors.orange
                      : Colors.green[400],
                ),
              ),
            ),

            const SizedBox(height: 32),
            _buildSectionTitle(
              'AVANTAGES ${card.category.label.toUpperCase()}',
            ),
            ...card.category.benefits.map(
              (b) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 20,
                      color: card.category.primaryColor,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      b,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Alertes de sécurité
            if (card.isBalanceLow) ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red[700]),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Attention : Votre solde est bas.',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: Colors.grey[500],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 15)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
