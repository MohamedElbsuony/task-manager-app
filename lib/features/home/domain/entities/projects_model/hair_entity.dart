import 'package:equatable/equatable.dart';

class HairEntity extends Equatable {
  final String? color;
  final String? type;

  const HairEntity({
    this.color,
    this.type,
  });

  @override
  List<Object?> get props => [
    color,
    type,

  ];
}
