import 'package:finance_app/models/model.dart';
import 'package:flutter/material.dart';

class AddRecipientSheet extends StatefulWidget {
  final Function(Recipient) onAdd;

  const AddRecipientSheet({super.key, required this.onAdd});

  @override
  State<AddRecipientSheet> createState() => _AddRecipientSheetState();
}

class _AddRecipientSheetState extends State<AddRecipientSheet> {
  final TextEditingController controller = TextEditingController();

  Recipient? foundRecipient;
  bool isSearching = false;

  Future<void> searchCard(String value) async {
    if (value.length < 16) return;

    setState(() => isSearching = true);

    await Future.delayed(const Duration(seconds: 2)); // fake API

    if (value == "1234567890123456") {
      foundRecipient = Recipient(
        name: "Nouveau Client",
        cardNumber: "**** **** **** 3456",
        image: "assets/profil/woman.png",
      );
    } else {
      foundRecipient = null;
    }

    setState(() => isSearching = false);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Ajouter un contact",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 20),

          // 🔹 Input
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Numéro de carte",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: searchCard,
          ),

          const SizedBox(height: 16),

          if (isSearching) const CircularProgressIndicator(),

          if (!isSearching && foundRecipient != null)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(foundRecipient!.image),
                ),
                title: Text(foundRecipient!.name),
                subtitle: Text(foundRecipient!.cardNumber),
              ),
            ),

          if (!isSearching &&
              foundRecipient == null &&
              controller.text.length >= 16)
            const Text(
              "Aucun utilisateur trouvé 😕",
              style: TextStyle(color: Colors.red),
            ),

          const SizedBox(height: 20),

          if (foundRecipient != null)
            ElevatedButton(
              onPressed: () {
                widget.onAdd(foundRecipient!);
                Navigator.pop(context);
              },
              child: const Text("Ajouter et sélectionner"),
            ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
