import '../../models/projects_model/hair.dart';
import '../../../domain/entities/projects_model/hair_entity.dart';

extension HairMapper on HairEntity {
  Hair toModel() {
    return Hair(
      color: color,
      type: type,
    );
  }
}
