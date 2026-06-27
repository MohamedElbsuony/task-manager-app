import '../../models/projects_model/coordinates.dart';
import '../../../domain/entities/projects_model/coordinates_entity.dart';

extension CoordinatesMapper on CoordinatesEntity {
  Coordinates toModel() {
    return Coordinates(
      lat: lat,
      lng: lng,
    );
  }
}
