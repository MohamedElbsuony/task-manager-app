import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/data/models/projects_model/coordinates.dart';
import '../../../domain/entities/projects_model/address_entity.dart';

class Address extends Equatable {
  final String? address;
  final String? city;
  final String? state;
  final String? stateCode;
  final String? postalCode;
  final Coordinates? coordinates;
  final String? country;

  const Address({
    this.address,
    this.city,
    this.state,
    this.stateCode,
    this.postalCode,
    this.coordinates,
    this.country,
  });

  Address copyWith({
  String? address,
  String? city,
  String? state,
  String? stateCode,
  String? postalCode,
  Coordinates? coordinates,
  String? country,
  }) {
    return Address(
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      stateCode: stateCode ?? this.stateCode,
      postalCode: postalCode ?? this.postalCode,
      coordinates: coordinates ?? this.coordinates,
      country: country ?? this.country,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'city': city,
      'state': state,
      'stateCode': stateCode,
      'postalCode': postalCode,
      'coordinates': coordinates,
      'country': country,

    };
  }

  AddressEntity toEntity() {
    return AddressEntity(
      address: address,
      city: city,
      state: state,
      stateCode: stateCode,
      postalCode: postalCode,
      coordinates: coordinates?.toEntity(),
      country: country,
    );
  }

  factory Address.fromMap(Map<String, dynamic> map) {
    return Address(
      address: map['address'] as String?,
      city: map['city'] as String?,
      state: map['state'] as String?,
      stateCode: map['stateCode'] as String?,
      postalCode: map['postalCode'] as String?,
      coordinates: map['coordinates'] != null ? Coordinates.fromMap(map['coordinates']) : null,
      country: map['country'] as String?,

    );
  }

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
