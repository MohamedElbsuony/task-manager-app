import 'package:equatable/equatable.dart';
import '../../../domain/entities/projects_model/hair_entity.dart';

class Hair extends Equatable {
  final String? color;
  final String? type;

  const Hair({
    this.color,
    this.type,
  });

  Hair copyWith({
  String? color,
  String? type,
  }) {
    return Hair(
      color: color ?? this.color,
      type: type ?? this.type,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': color,
      'type': type,

    };
  }

  HairEntity toEntity() {
    return HairEntity(
      color: color,
      type: type,
    );
  }

  factory Hair.fromMap(Map<String, dynamic> map) {
    return Hair(
      color: map['color'] as String?,
      type: map['type'] as String?,

    );
  }

  @override
  List<Object?> get props => [
    color,
    type,

  ];
}
