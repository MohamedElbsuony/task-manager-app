import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/coordinates_entity.dart';

class AddressEntity extends Equatable {
  final String? address;
  final String? city;
  final String? state;
  final String? stateCode;
  final String? postalCode;
  final CoordinatesEntity? coordinates;
  final String? country;

  const AddressEntity({
    this.address,
    this.city,
    this.state,
    this.stateCode,
    this.postalCode,
    this.coordinates,
    this.country,
  });

  @override
  List<Object?> get props => [
    address,
    city,
    state,
    stateCode,
    postalCode,
    coordinates,
    country,

  ];
}
