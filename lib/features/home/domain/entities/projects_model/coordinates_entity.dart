import 'package:equatable/equatable.dart';

class CoordinatesEntity extends Equatable {
  final double? lat;
  final double? lng;

  const CoordinatesEntity({
    this.lat,
    this.lng,
  });

  @override
  List<Object?> get props => [
    lat,
    lng,

  ];
}
