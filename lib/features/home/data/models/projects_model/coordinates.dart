import 'package:equatable/equatable.dart';
import '../../../domain/entities/projects_model/coordinates_entity.dart';

class Coordinates extends Equatable {
  final double? lat;
  final double? lng;

  const Coordinates({
    this.lat,
    this.lng,
  });

  Coordinates copyWith({
  double? lat,
  double? lng,
  }) {
    return Coordinates(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lat': lat,
      'lng': lng,

    };
  }

  CoordinatesEntity toEntity() {
    return CoordinatesEntity(
      lat: lat,
      lng: lng,
    );
  }

  factory Coordinates.fromMap(Map<String, dynamic> map) {
    return Coordinates(
      lat: map['lat']?.toDouble() as double?,
      lng: map['lng']?.toDouble() as double?,

    );
  }

  @override
  List<Object?> get props => [
    lat,
    lng,

  ];
}
