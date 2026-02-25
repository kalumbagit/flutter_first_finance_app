import 'package:flutter/material.dart';
import 'package:finance_app/ui/card.dart' show CardBrand;

enum CardCategory { classic, premium, platinum }

extension CardCategoryExtension on CardCategory {
  String get label {
    switch (this) {
      case CardCategory.classic:
        return 'Classique';
      case CardCategory.premium:
        return 'Premium';
      case CardCategory.platinum:
        return 'Platinum';
    }
  }

  double get monthlyLimit {
    switch (this) {
      case CardCategory.classic:
        return 5000;
      case CardCategory.premium:
        return 15000;
      case CardCategory.platinum:
        return 50000;
    }
  }

  String get monthlyLimitText {
    switch (this) {
      case CardCategory.classic:
        return '5 000 XOF/mois';
      case CardCategory.premium:
        return '15 000 XOF/mois';
      case CardCategory.platinum:
        return '50 000 XOF/mois';
    }
  }

  List<String> get benefits {
    switch (this) {
      case CardCategory.classic:
        return [
          'Transactions en ligne',
          'Retrait aux guichets',
          'Plafond : 5 000 XOF/mois',
          'Support client 24/7',
        ];
      case CardCategory.premium:
        return [
          'Cashback 1%',
          'Assurance voyage',
          'Accès salons VIP',
          'Plafond : 15 000 XOF/mois',
          'Support client prioritaire',
          'Transactions illimitées',
        ];
      case CardCategory.platinum:
        return [
          'Cashback 2%',
          'Assurance voyage premium',
          'Accès salons VIP mondiaux',
          'Plafond : 50 000 XOF/mois',
          'Gestionnaire personnel',
          'Transactions illimitées',
          'Remboursement d\'urgence',
        ];
    }
  }

  Color get primaryColor {
    switch (this) {
      case CardCategory.classic:
        return Colors.blue;
      case CardCategory.premium:
        return Colors.purple;
      case CardCategory.platinum:
        return Colors.pinkAccent;
    }
  }

  Color get secondaryColor {
    switch (this) {
      case CardCategory.classic:
        return Colors.purple;
      case CardCategory.premium:
        return Colors.pinkAccent;
      case CardCategory.platinum:
        return Colors.blue;
    }
  }

  double get annualFee {
    switch (this) {
      case CardCategory.classic:
        return 0;
      case CardCategory.premium:
        return 5000;
      case CardCategory.platinum:
        return 15000;
    }
  }
}

class ManagedCard {
  final String id;
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final CardBrand brand;
  final CardCategory category;
  final double balance;
  final double monthlySpent;
  final DateTime createdAt;
  final bool isActive;

  ManagedCard({
    required this.id,
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.brand,
    required this.category,
    required this.balance,
    this.monthlySpent = 0,
    required this.createdAt,
    this.isActive = true,
  });

  double get monthlyRemainingLimit {
    return category.monthlyLimit - monthlySpent;
  }

  double get monthlyLimitPercentage {
    return (monthlySpent / category.monthlyLimit).clamp(0.0, 1.0);
  }

  bool get isBalanceLow => balance < 1000;
  bool get isMonthlyLimitNearReached => monthlyLimitPercentage >= 0.8;

  ManagedCard copyWith({
    String? id,
    String? cardNumber,
    String? cardHolder,
    String? expiryDate,
    CardBrand? brand,
    CardCategory? category,
    double? balance,
    double? monthlySpent,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return ManagedCard(
      id: id ?? this.id,
      cardNumber: cardNumber ?? this.cardNumber,
      cardHolder: cardHolder ?? this.cardHolder,
      expiryDate: expiryDate ?? this.expiryDate,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      balance: balance ?? this.balance,
      monthlySpent: monthlySpent ?? this.monthlySpent,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

class CardCreationData {
  final double fundingAmount;
  final CardBrand brand;
  final CardCategory category;
  final String cardHolder;

  CardCreationData({
    required this.fundingAmount,
    required this.brand,
    required this.category,
    required this.cardHolder,
  });

  bool get isComplete => fundingAmount > 0 && cardHolder.isNotEmpty;
}
