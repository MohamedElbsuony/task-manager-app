import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/address_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/bank_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/company_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/crypto_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/hair_entity.dart';

class UsersEntity extends Equatable {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? maidenName;
  final int? age;
  final String? gender;
  final String? email;
  final String? phone;
  final String? username;
  final String? password;
  final String? birthDate;
  final String? image;
  final String? bloodGroup;
  final double? height;
  final double? weight;
  final String? eyeColor;
  final HairEntity? hair;
  final String? ip;
  final AddressEntity? address;
  final String? macAddress;
  final String? university;
  final BankEntity? bank;
  final CompanyEntity? company;
  final String? ein;
  final String? ssn;
  final String? userAgent;
  final CryptoEntity? crypto;
  final String? role;

  const UsersEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.maidenName,
    this.age,
    this.gender,
    this.email,
    this.phone,
    this.username,
    this.password,
    this.birthDate,
    this.image,
    this.bloodGroup,
    this.height,
    this.weight,
    this.eyeColor,
    this.hair,
    this.ip,
    this.address,
    this.macAddress,
    this.university,
    this.bank,
    this.company,
    this.ein,
    this.ssn,
    this.userAgent,
    this.crypto,
    this.role,
  });

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    maidenName,
    age,
    gender,
    email,
    phone,
    username,
    password,
    birthDate,
    image,
    bloodGroup,
    height,
    weight,
    eyeColor,
    hair,
    ip,
    address,
    macAddress,
    university,
    bank,
    company,
    ein,
    ssn,
    userAgent,
    crypto,
    role,

  ];
}
