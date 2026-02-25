import 'dart:async';
import 'package:finance_app/models/model.dart';
import 'package:finance_app/ui/transfert/card_type.dart';
import 'package:finance_app/ui/transfert/montant_selector.dart';
import 'package:finance_app/ui/transfert/transfert_profil.dart';
import 'package:finance_app/ui/transfert/select_receiver.dart';
import 'package:finance_app/ui/transfert/add_receiver.dart';
import 'package:flutter/material.dart';
import 'package:finance_app/ui/notifications.dart';

class TransfertsPage extends StatefulWidget {
  const TransfertsPage({super.key});

  @override
  State<TransfertsPage> createState() => _TransfertsPageState();
}

class _TransfertsPageState extends State<TransfertsPage> {
  bool isSending = false;

  // 🔹 Data cartes
  final cards = [
    CardInfo(cardType: "Visa", cardNumber: "**** **** **** 9018"),
    CardInfo(cardType: "Mastercard", cardNumber: "**** **** **** 3344"),
    CardInfo(cardType: "American Express", cardNumber: "**** **** **** 1122"),
  ];

  // 🔹 STATE GLOBAL
  Recipient? selectedRecipient;
  CardInfo? selectedCard;
  String montant = "";
  String note = "";

  // 🔹 Liste des receveurs
  final List<Recipient> recipients = [
    Recipient(
      name: "Alice",
      cardNumber: "**** **** **** 1234",
      image: "assets/profil/woman.png",
    ),
    Recipient(
      name: "Bob",
      cardNumber: "**** **** **** 5678",
      image: "assets/profil/woman2.png",
    ),
  ];

  // =========================
  // 🔹 STATE INITIAL
  // =========================
  @override
  void initState() {
    super.initState();
    selectedCard = cards.isNotEmpty ? cards[0] : null;
  }

  // =========================
  // 🔹 SELECT RECEIVER
  // =========================
  void openRecipientSelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return SelectReceiverSheet(
          recipients: recipients,
          onSelect: (r) {
            setState(() {
              selectedRecipient = r;
            });
            Navigator.pop(context);
          },
          onAddNew: () {
            Navigator.pop(context);
            openAddRecipientForm();
          },
        );
      },
    );
  }

  // =========================
  // 🔹 ADD RECEIVER
  // =========================
  void openAddRecipientForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return AddRecipientSheet(
          onAdd: (recipient) {
            setState(() {
              recipients.add(recipient);
              selectedRecipient = recipient;
            });
          },
        );
      },
    );
  }

  // =========================
  // 🔹 TRANSACTION
  // =========================
  void effectuerTransfert() async {
    if (isSending) return;

    // 🔴 Validation
    if (selectedRecipient == null || selectedCard == null || montant.isEmpty) {
      debugPrint("❌ Données incomplètes");
      // 🔔 Affichage notification
      AppSnackBar.show(
        context,
        message: 'Veillez resaisir le montant pour des raisons de securite',
        type: SnackBarType.alert,
      );
      return;
    }

    // ✅ Construire Sender
    final sender = Sender(
      cardType: selectedCard!.cardType,
      cardNumber: selectedCard!.cardNumber,
      montant: montant,
      note: note,
    );

    // ✅ Construire Transaction
    final transaction = Transaction(
      sender: sender,
      receipt: selectedRecipient!,
    );

    // 🧾 LOG
    debugPrint(transaction.toString());

    // 🔄 Simulation envoi
    if (!mounted) return; // protège tout setState
    setState(() {
      isSending = true;
    });

    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return; // protège tout setState et context

    setState(() {
      isSending = false;
    });

    // 🔔 Affichage notification
    AppSnackBar.show(
      context,
      message:
          'Transfert de \$$montant vers ${selectedRecipient!.name} terminé',
      type: SnackBarType.success,
    );

    // Optionnel : reset des champs
    setState(() {
      //selectedRecipient = null;
      selectedCard = cards.isNotEmpty ? cards[0] : null;
      montant = "";
      note = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: Colors.black,
                size: 14,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            const Text(
              'Transferts',
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 🔹 RECEIVER
                  TransfertProfil(
                    name: selectedRecipient?.name ?? "Choisir destinataire",
                    cardNumber: selectedRecipient?.cardNumber ?? "",
                    image: selectedRecipient?.image ?? "profil/woman2.png",
                    onRecipientTap: openRecipientSelector,
                    label: selectedRecipient == null ? "Ajouter" : "Modifier",
                  ),

                  const SizedBox(height: 12),

                  // 🔹 CARD
                  CardTypeListe(
                    cards: cards,
                    initialCard: selectedCard,
                    onChanged: (data) {
                      setState(() {
                        selectedCard = data;
                      });
                    },
                  ),

                  const SizedBox(height: 12),

                  // 🔹 MONTANT
                  MontantSelector(
                    onSend: (data) {
                      setState(() {
                        montant = data["montant"];
                        note = data["note"];
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  // 🔹 BOUTON
                  // 🔹 BOUTON D'ACTION CORRIGÉ
                  // Remplacement de Align (qui bug dans ListView) par un simple Center ou SizedBox
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: (selectedRecipient == null || isSending)
                          ? null
                          : effectuerTransfert,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: isSending
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              "Confirmer le transfert",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
