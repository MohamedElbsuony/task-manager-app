import '../../models/projects_model/bank.dart';
import '../../../domain/entities/projects_model/bank_entity.dart';

extension BankMapper on BankEntity {
  Bank toModel() {
    return Bank(
      cardExpire: cardExpire,
      cardNumber: cardNumber,
      cardType: cardType,
      currency: currency,
      iban: iban,
    );
  }
}
