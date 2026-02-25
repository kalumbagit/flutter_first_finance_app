import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  String _filter = "Tous"; // Filtres: Tous, Lus, Non lus

  // Simulation de données
  final List<Map<String, dynamic>> _notifications = [
    {
      "id": 1,
      "title": "Dépôt réussi",
      "desc": "Votre compte a été crédité de 50,000 FCFA.",
      "time": "Il y a 2 min",
      "isRead": false,
      "type": "finance",
    },
    {
      "id": 2,
      "title": "Sécurité",
      "desc": "Nouvelle connexion détectée sur un iPhone 15.",
      "time": "Il y a 1h",
      "isRead": false,
      "type": "security",
    },
    {
      "id": 3,
      "title": "Mise à jour",
      "desc": "La version 2.1.0 est disponible.",
      "time": "Hier",
      "isRead": true,
      "type": "info",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // Filtrage de la liste
    List<Map<String, dynamic>> filteredList = _notifications.where((n) {
      if (_filter == "Lus") return n['isRead'] == true;
      if (_filter == "Non lus") return n['isRead'] == false;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFE),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                for (var n in _notifications) {
                  n['isRead'] = true;
                }
              });
            },
            child: const Text("Tout lire", style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
      body: Column(
        children: [
          // --- 🏷️ FILTRES (Chips) ---
          _buildFilterBar(),

          // --- 🔔 LISTE DES NOTIFS ---
          Expanded(
            child: filteredList.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    itemCount: filteredList.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 2),
                    itemBuilder: (context, index) {
                      final notif = filteredList[index];
                      return _buildNotificationItem(notif, colors);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Widget : Barre de filtres
  Widget _buildFilterBar() {
    return Container(
      height: 60,
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: ["Tous", "Non lus", "Lus"].map((f) {
          bool isSelected = _filter == f;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(f),
              selected: isSelected,
              onSelected: (val) => setState(() => _filter = f),
              selectedColor: const Color(0xFF1A73E8).withOpacity(0.1),
              backgroundColor: Colors.grey[50],
              labelStyle: TextStyle(
                color: isSelected ? const Color(0xFF1A73E8) : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF1A73E8).withOpacity(0.2)
                    : Colors.transparent,
              ),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  // Widget : Item de Notification
  Widget _buildNotificationItem(
    Map<String, dynamic> notif,
    ColorScheme colors,
  ) {
    bool isRead = notif['isRead'];

    return InkWell(
      onTap: () => setState(() => notif['isRead'] = true),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        // Couleur de fond : Légèrement bleue si non lu
        decoration: BoxDecoration(
          color: isRead
              ? Colors.transparent
              : const Color(0xFF1A73E8).withOpacity(0.04),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Indicateur visuel (point bleu)
            if (!isRead)
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 12),
                child: CircleAvatar(radius: 4, backgroundColor: colors.primary),
              )
            else
              const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        notif['title'],
                        style: TextStyle(
                          fontWeight: isRead
                              ? FontWeight.w500
                              : FontWeight.w700,
                          fontSize: 15,
                          color: isRead ? Colors.grey[700] : Colors.black,
                        ),
                      ),
                      Text(
                        notif['time'],
                        style: TextStyle(fontSize: 11, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notif['desc'],
                    style: TextStyle(
                      fontSize: 13,
                      color: isRead ? Colors.grey[500] : Colors.grey[800],
                      height: 1.4,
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none_rounded,
            size: 60,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            "Aucune notification",
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}
