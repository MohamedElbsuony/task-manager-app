import '../../models/projects_model/crypto.dart';
import '../../../domain/entities/projects_model/crypto_entity.dart';

extension CryptoMapper on CryptoEntity {
  Crypto toModel() {
    return Crypto(
      coin: coin,
      wallet: wallet,
      network: network,
    );
  }
}
