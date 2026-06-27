import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/data/models/projects_model/address.dart';
import '../../../domain/entities/projects_model/company_entity.dart';

class Company extends Equatable {
  final String? department;
  final String? name;
  final String? title;
  final Address? address;

  const Company({
    this.department,
    this.name,
    this.title,
    this.address,
  });

  Company copyWith({
  String? department,
  String? name,
  String? title,
  Address? address,
  }) {
    return Company(
      department: department ?? this.department,
      name: name ?? this.name,
      title: title ?? this.title,
      address: address ?? this.address,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'department': department,
      'name': name,
      'title': title,
      'address': address,

    };
  }

  CompanyEntity toEntity() {
    return CompanyEntity(
      department: department,
      name: name,
      title: title,
      address: address?.toEntity(),
    );
  }

  factory Company.fromMap(Map<String, dynamic> map) {
    return Company(
      department: map['department'] as String?,
      name: map['name'] as String?,
      title: map['title'] as String?,
      address: map['address'] != null ? Address.fromMap(map['address']) : null,

    );
  }

  @override
  List<Object?> get props => [
    department,
    name,
    title,
    address,

  ];
}
