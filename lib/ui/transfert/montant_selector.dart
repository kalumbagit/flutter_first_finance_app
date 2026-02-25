import 'package:flutter/material.dart';

class MontantSelector extends StatefulWidget {
  final ValueChanged<Map<String, dynamic>>? onSend;
  const MontantSelector({super.key, this.onSend});

  @override
  State<MontantSelector> createState() => _MontantSelectorState();
}

class _MontantSelectorState extends State<MontantSelector> {
  int montant = 0;
  final TextEditingController noteController = TextEditingController();
  bool visibleValider = false;

  void ajouterMontant(int valeur) {
    setState(() {
      montant += valeur;
      visibleValider = montant > 0;
    });
  }

  void ajouterChiffre(int chiffre) {
    setState(() {
      // Protection pour éviter de dépasser les limites des entiers
      String nouveauMontant = "$montant$chiffre";
      if (nouveauMontant.length < 10) {
        montant = int.parse(nouveauMontant);
      }
      visibleValider = montant > 0;
    });
  }

  void effacerMontant() {
    setState(() {
      montant = 0;
      visibleValider = false;
      noteController.clear();
    });
  }

  void envoyer() {
    widget.onSend?.call({
      "montant": montant.toString(),
      "note": noteController.text,
    });
    setState(() {
      // On peut choisir de reset ou non après l'envoi
      // montant = 0;
      visibleValider = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // Utilisation d'un LayoutBuilder pour obtenir les contraintes parentes
    return LayoutBuilder(
      builder: (context, constraints) {
        // On définit une largeur de sécurité (soit le parent, soit l'écran)
        double width = constraints.maxWidth == double.infinity
            ? MediaQuery.of(context).size.width
            : constraints.maxWidth;

        return Container(
          width: width,
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(12),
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
            mainAxisSize:
                MainAxisSize.min, // Important pour les BottomSheets ou Listes
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔹 Affichage montant
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "\$ $montant",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: colors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 Note
              TextField(
                controller: noteController,
                decoration: InputDecoration(
                  labelText: "Ajouter une note",
                  prefixIcon: const Icon(Icons.edit_note),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // 🔹 Boutons montant rapide (Correction largeur)
              // 🔹 Boutons montant rapide avec Scroll Horizontal (CORRIGÉ)
              SizedBox(
                height:
                    50, // On fixe une hauteur pour éviter les problèmes de contraintes
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    // On utilise MainAxisSize.min pour que la Row ne force pas de largeur infinie
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildQuickAmountButton("5", 5),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("10", 10),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("20", 20),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("50", 50),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("100", 100),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("200", 200),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("500", 500),
                      const SizedBox(width: 8),
                      _buildQuickAmountButton("1000", 1000),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // 🔹 Clavier 1→9
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 2.2,
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  final chiffre = index + 1;
                  return OutlinedButton(
                    onPressed: () => ajouterChiffre(chiffre),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "$chiffre",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 8),

              // 🔹 Ligne 0 + Effacer + Valider (Correction de l'erreur infinie)
              SizedBox(
                height: 50,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Bouton 0
                    Expanded(
                      flex: 1,
                      child: OutlinedButton(
                        onPressed: () => ajouterChiffre(0),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "0",
                          style: TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    // Bouton Effacer
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: effacerMontant,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Effacer",
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ),

                    // Bouton OK (visible si montant > 0)
                    if (visibleValider) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: envoyer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colors.primary,
                            foregroundColor: colors.onPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            "OK",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget helper pour les boutons 10, 20, 50
  // Widget helper CORRIGÉ
  Widget _buildQuickAmountButton(String label, int value) {
    return ActionChip(
      label: Text("+\$$label"),
      onPressed: () => ajouterMontant(value),
      backgroundColor: Colors.blue.withValues(alpha: 0.1),
      labelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blue,
        fontSize: 13, // Un peu plus petit pour en voir plus à l'écran
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}
