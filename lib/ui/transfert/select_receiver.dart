import 'package:finance_app/models/model.dart';
import 'package:flutter/material.dart';

class SelectReceiverSheet extends StatelessWidget {
  final List<Recipient> recipients;
  final Function(Recipient) onSelect;
  final VoidCallback onAddNew;

  const SelectReceiverSheet({
    super.key,
    required this.recipients,
    required this.onSelect,
    required this.onAddNew,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: Column(
          children: [
            // 🔹 Handle
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const Text(
              "Choisir un destinataire",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            // 🔹 Liste
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: recipients.length,
                itemBuilder: (context, index) {
                  final r = recipients[index];

                  return Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.grey.shade200),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(r.image),
                      ),
                      title: Text(r.name),
                      subtitle: Text(r.cardNumber),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => onSelect(r),
                    ),
                  );
                },
              ),
            ),

            // 🔹 Bouton Ajouter
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: onAddNew,
                icon: const Icon(Icons.add),
                label: const Text("Ajouter un contact"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
