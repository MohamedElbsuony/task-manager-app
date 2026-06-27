import 'package:equatable/equatable.dart';
import '../../../domain/entities/projects_model/bank_entity.dart';

class Bank extends Equatable {
  final String? cardExpire;
  final String? cardNumber;
  final String? cardType;
  final String? currency;
  final String? iban;

  const Bank({
    this.cardExpire,
    this.cardNumber,
    this.cardType,
    this.currency,
    this.iban,
  });

  Bank copyWith({
  String? cardExpire,
  String? cardNumber,
  String? cardType,
  String? currency,
  String? iban,
  }) {
    return Bank(
      cardExpire: cardExpire ?? this.cardExpire,
      cardNumber: cardNumber ?? this.cardNumber,
      cardType: cardType ?? this.cardType,
      currency: currency ?? this.currency,
      iban: iban ?? this.iban,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardExpire': cardExpire,
      'cardNumber': cardNumber,
      'cardType': cardType,
      'currency': currency,
      'iban': iban,

    };
  }

  BankEntity toEntity() {
    return BankEntity(
      cardExpire: cardExpire,
      cardNumber: cardNumber,
      cardType: cardType,
      currency: currency,
      iban: iban,
    );
  }

  factory Bank.fromMap(Map<String, dynamic> map) {
    return Bank(
      cardExpire: map['cardExpire'] as String?,
      cardNumber: map['cardNumber'] as String?,
      cardType: map['cardType'] as String?,
      currency: map['currency'] as String?,
      iban: map['iban'] as String?,

    );
  }

  @override
  List<Object?> get props => [
    cardExpire,
    cardNumber,
    cardType,
    currency,
    iban,

  ];
}
