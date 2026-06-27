import 'package:task_manager/features/home/data/mappers/projects_model/coordinates_mapper.dart';

import '../../models/projects_model/address.dart';
import '../../../domain/entities/projects_model/address_entity.dart';

extension AddressMapper on AddressEntity {
  Address toModel() {
    return Address(
      address: address,
      city: city,
      state: state,
      stateCode: stateCode,
      postalCode: postalCode,
      coordinates: coordinates?.toModel(),
      country: country,
    );
  }
}
