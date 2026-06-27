import 'package:equatable/equatable.dart';
import '../../../domain/entities/projects_model/crypto_entity.dart';

class Crypto extends Equatable {
  final String? coin;
  final String? wallet;
  final String? network;

  const Crypto({
    this.coin,
    this.wallet,
    this.network,
  });

  Crypto copyWith({
  String? coin,
  String? wallet,
  String? network,
  }) {
    return Crypto(
      coin: coin ?? this.coin,
      wallet: wallet ?? this.wallet,
      network: network ?? this.network,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coin': coin,
      'wallet': wallet,
      'network': network,

    };
  }

  CryptoEntity toEntity() {
    return CryptoEntity(
      coin: coin,
      wallet: wallet,
      network: network,
    );
  }

  factory Crypto.fromMap(Map<String, dynamic> map) {
    return Crypto(
      coin: map['coin'] as String?,
      wallet: map['wallet'] as String?,
      network: map['network'] as String?,

    );
  }

  @override
  List<Object?> get props => [
    coin,
    wallet,
    network,

  ];
}
