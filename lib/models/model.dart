class CardInfo {
  final String cardType; // Visa, Mastercard, etc
  final String cardNumber; // **** **** **** 9018

  const CardInfo({required this.cardType, required this.cardNumber});

  @override
  String toString() {
    return "$cardType $cardNumber";
  }
}

class Recipient {
  final String name;
  final String cardNumber;
  final String image;

  Recipient({
    required this.name,
    required this.cardNumber,
    required this.image,
  });
}

class Sender {
  final String cardNumber;
  final String cardType;
  final String note;
  final String montant;

  Sender({
    required this.cardType,
    required this.cardNumber,
    required this.montant,
    this.note = "",
  });
}

class Transaction {
  final Sender sender;
  final Recipient receipt;
  Transaction({required this.sender, required this.receipt});
  @override
  String toString() {
    return '''
====== TRANSACTION ======
Sender:
  Type: ${sender.cardType}
  Card: ${sender.cardNumber}
  Montant: ${sender.montant}
  Note: ${sender.note}

Receiver:
  Name: ${receipt.name}
  Card: ${receipt.cardNumber}
========================
''';
  }
}
