import 'package:equatable/equatable.dart';

class CryptoEntity extends Equatable {
  final String? coin;
  final String? wallet;
  final String? network;

  const CryptoEntity({
    this.coin,
    this.wallet,
    this.network,
  });

  @override
  List<Object?> get props => [
    coin,
    wallet,
    network,

  ];
}
