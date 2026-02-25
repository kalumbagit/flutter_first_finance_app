import 'package:flutter/material.dart';

class AccountManager extends StatelessWidget {
  const AccountManager({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Mon Portefeuille',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // --- 💳 CARTE DE SOLDE ---
            _buildBalanceCard(colors),

            const SizedBox(height: 30),

            // --- ⚡ ACTIONS RAPIDES ---
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    label: "Ajouter",
                    icon: Icons.add_rounded,
                    color: const Color(0xFF1A73E8),
                    onTap: () => _showTopUpDialog(context),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildActionButton(
                    context,
                    label: "Retirer",
                    icon: Icons.file_upload_outlined,
                    color: Colors.black87,
                    onTap: () => _showWithdrawDialog(context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // --- 🕒 HISTORIQUE ---
            const Text(
              "Transactions Récentes",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildTransactionList(),
          ],
        ),
      ),
    );
  }

  // Widget : Carte de Solde
  Widget _buildBalanceCard(ColorScheme colors) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primary, colors.primary.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Solde Total",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "2 450 000 FCFA",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  // Widget : Bouton d'action
  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Widget : Liste des transactions (Les 5 dernières)
  Widget _buildTransactionList() {
    final transactions = [
      {
        "title": "Dépôt Mobile Money",
        "date": "Aujourd'hui",
        "amount": "+50,000",
        "isCredit": true,
      },
      {
        "title": "Retrait Espèces",
        "date": "Hier",
        "amount": "-15,000",
        "isCredit": false,
      },
      {
        "title": "Approvisionnement",
        "date": "22 fév",
        "amount": "+120,000",
        "isCredit": true,
      },
      {
        "title": "Frais de Service",
        "date": "20 fév",
        "amount": "-2,500",
        "isCredit": false,
      },
      {
        "title": "Dépôt Banque",
        "date": "18 fév",
        "amount": "+300,000",
        "isCredit": true,
      },
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (context, index) =>
          Divider(color: Colors.grey.shade100, height: 1),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (tx['isCredit'] as bool)
                  ? Colors.green.withValues(alpha: 0.1)
                  : Colors.red.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              (tx['isCredit'] as bool)
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              color: (tx['isCredit'] as bool) ? Colors.green : Colors.red,
              size: 20,
            ),
          ),
          title: Text(
            tx['title'] as String,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          subtitle: Text(
            tx['date'] as String,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
          ),
          trailing: Text(
            tx['amount'] as String,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: (tx['isCredit'] as bool) ? Colors.green : Colors.black87,
            ),
          ),
        );
      },
    );
  }

  // Fonctions de dialogues (Soft Dialogs)
  void _showTopUpDialog(BuildContext context) {
    bool hasPerm = false; // À remplacer par votre logique d'état réelle

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              surfaceTintColor: Colors.transparent,
              title: Text(
                !hasPerm ? "Identification Requise" : "Ajouter des fonds",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              content: SingleChildScrollView(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: !hasPerm
                      ? _buildPermissionForm(
                          onSuccess: () => setState(() => hasPerm = true),
                        )
                      : _buildTopUpForm(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Annuler",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Sous-widget : Formulaire d'identification (Si pas de hasPerm)
  Widget _buildPermissionForm({required VoidCallback onSuccess}) {
    return Column(
      children: [
        const Text(
          "Veuillez fournir vos informations pour activer les dépôts.",
        ),
        const SizedBox(height: 16),
        _buildField(label: "Nom complet", icon: Icons.person_outline),
        const SizedBox(height: 12),
        _buildFileUploadField(), // Bouton pour le fichier de déclaration
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: onSuccess,
          child: const Text("Vérifier mes infos"),
        ),
      ],
    );
  }

  // Sous-widget : Formulaire de Dépôt réel
  Widget _buildTopUpForm() {
    return Column(
      children: [
        _buildDropdownField(label: "Source", options: ["Banque", "OM", "MOMO"]),
        const SizedBox(height: 12),
        _buildField(label: "Numéro de la source", icon: Icons.phone_android),
        const SizedBox(height: 12),
        _buildField(
          label: "Montant à débiter",
          icon: Icons.monetization_on_outlined,
          isNumber: true,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => /* Traitement */ {},
          child: const Text("Confirmer le dépôt"),
        ),
      ],
    );
  }

  void _showWithdrawDialog(BuildContext context) {
    int step = 1; // 1: Info, 2: OTP, 3: Recap

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              title: Text(step == 3 ? "Récapitulatif" : "Retrait de fonds"),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    if (step == 1) ...[
                      _buildField(
                        label: "Destination (Numéro/RIB)",
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildField(
                        label: "Montant",
                        icon: Icons.remove_circle_outline,
                        isNumber: true,
                      ),
                    ] else if (step == 2) ...[
                      const Text("Un code OTP a été envoyé au +237..."),
                      const SizedBox(height: 16),
                      _buildField(
                        label: "Code OTP",
                        icon: Icons.lock_clock_outlined,
                        isNumber: true,
                      ),
                    ] else if (step == 3) ...[
                      _buildRecapLine("Montant", "50,000 FCFA"),
                      _buildRecapLine("Taux (2%)", "1,000 FCFA"),
                      const Divider(),
                      _buildRecapLine(
                        "Net à recevoir",
                        "49,000 FCFA",
                        isBold: true,
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    if (step < 3) {
                      setState(() => step++);
                    } else {
                      Navigator.pop(context);
                      _showSuccessSnackBar(context);
                    }
                  },
                  child: Text(step == 3 ? "Confirmer" : "Suivant"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Champ de saisie stylisé
  Widget _buildField({
    required String label,
    required IconData icon,
    bool isNumber = false,
  }) {
    return TextField(
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, size: 20),
        labelText: label,
        labelStyle: const TextStyle(fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }

  // Ligne de récapitulatif propre
  Widget _buildRecapLine(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Notification de fin
  void _showSuccessSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          "Transaction en cours... Vous recevrez une notification.",
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Colors.black87,
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required List<String> options,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
            prefixIcon: const Icon(Icons.account_balance_rounded, size: 20),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
            // Utilise le style déjà défini dans ton Theme pour la cohérence
          ),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.grey[400],
          ),
          items: options.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            // Logique de sélection ici
          },
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(20), // Menu déroulant arrondi
          isExpanded: true,
        ),
      ],
    );
  }

  Widget _buildFileUploadField() {
    return InkWell(
      onTap: () {
        /* Logique pour ouvrir le sélecteur de fichiers */
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade200,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_upload_outlined, color: Colors.blue[600]),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Déclaration de revenus",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Format PDF ou Image (Max 5Mo)",
                    style: TextStyle(fontSize: 11, color: Colors.grey[500]),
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
