import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/address_entity.dart';

class CompanyEntity extends Equatable {
  final String? department;
  final String? name;
  final String? title;
  final AddressEntity? address;

  const CompanyEntity({
    this.department,
    this.name,
    this.title,
    this.address,
  });

  @override
  List<Object?> get props => [
    department,
    name,
    title,
    address,

  ];
}
