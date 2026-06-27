import 'package:equatable/equatable.dart';

class BankEntity extends Equatable {
  final String? cardExpire;
  final String? cardNumber;
  final String? cardType;
  final String? currency;
  final String? iban;

  const BankEntity({
    this.cardExpire,
    this.cardNumber,
    this.cardType,
    this.currency,
    this.iban,
  });

  @override
  List<Object?> get props => [
    cardExpire,
    cardNumber,
    cardType,
    currency,
    iban,

  ];
}
