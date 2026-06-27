import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/data/models/projects_model/address.dart';
import 'package:task_manager/features/home/data/models/projects_model/bank.dart';
import 'package:task_manager/features/home/data/models/projects_model/company.dart';
import 'package:task_manager/features/home/data/models/projects_model/crypto.dart';
import 'package:task_manager/features/home/data/models/projects_model/hair.dart';
import '../../../domain/entities/projects_model/users_entity.dart';

class Users extends Equatable {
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
  final Hair? hair;
  final String? ip;
  final Address? address;
  final String? macAddress;
  final String? university;
  final Bank? bank;
  final Company? company;
  final String? ein;
  final String? ssn;
  final String? userAgent;
  final Crypto? crypto;
  final String? role;

  const Users({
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

  Users copyWith({
  int? id,
  String? firstName,
  String? lastName,
  String? maidenName,
  int? age,
  String? gender,
  String? email,
  String? phone,
  String? username,
  String? password,
  String? birthDate,
  String? image,
  String? bloodGroup,
  double? height,
  double? weight,
  String? eyeColor,
  Hair? hair,
  String? ip,
  Address? address,
  String? macAddress,
  String? university,
  Bank? bank,
  Company? company,
  String? ein,
  String? ssn,
  String? userAgent,
  Crypto? crypto,
  String? role,
  }) {
    return Users(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      maidenName: maidenName ?? this.maidenName,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      username: username ?? this.username,
      password: password ?? this.password,
      birthDate: birthDate ?? this.birthDate,
      image: image ?? this.image,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      eyeColor: eyeColor ?? this.eyeColor,
      hair: hair ?? this.hair,
      ip: ip ?? this.ip,
      address: address ?? this.address,
      macAddress: macAddress ?? this.macAddress,
      university: university ?? this.university,
      bank: bank ?? this.bank,
      company: company ?? this.company,
      ein: ein ?? this.ein,
      ssn: ssn ?? this.ssn,
      userAgent: userAgent ?? this.userAgent,
      crypto: crypto ?? this.crypto,
      role: role ?? this.role,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'maidenName': maidenName,
      'age': age,
      'gender': gender,
      'email': email,
      'phone': phone,
      'username': username,
      'password': password,
      'birthDate': birthDate,
      'image': image,
      'bloodGroup': bloodGroup,
      'height': height,
      'weight': weight,
      'eyeColor': eyeColor,
      'hair': hair,
      'ip': ip,
      'address': address,
      'macAddress': macAddress,
      'university': university,
      'bank': bank,
      'company': company,
      'ein': ein,
      'ssn': ssn,
      'userAgent': userAgent,
      'crypto': crypto,
      'role': role,

    };
  }

  UsersEntity toEntity() {
    return UsersEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      maidenName: maidenName,
      age: age,
      gender: gender,
      email: email,
      phone: phone,
      username: username,
      password: password,
      birthDate: birthDate,
      image: image,
      bloodGroup: bloodGroup,
      height: height,
      weight: weight,
      eyeColor: eyeColor,
      hair: hair?.toEntity(),
      ip: ip,
      address: address?.toEntity(),
      macAddress: macAddress,
      university: university,
      bank: bank?.toEntity(),
      company: company?.toEntity(),
      ein: ein,
      ssn: ssn,
      userAgent: userAgent,
      crypto: crypto?.toEntity(),
      role: role,
    );
  }

  factory Users.fromMap(Map<String, dynamic> map) {
    return Users(
      id: map['id']?.toInt() as int?,
      firstName: map['firstName'] as String?,
      lastName: map['lastName'] as String?,
      maidenName: map['maidenName'] as String?,
      age: map['age']?.toInt() as int?,
      gender: map['gender'] as String?,
      email: map['email'] as String?,
      phone: map['phone'] as String?,
      username: map['username'] as String?,
      password: map['password'] as String?,
      birthDate: map['birthDate'] as String?,
      image: map['image'] as String?,
      bloodGroup: map['bloodGroup'] as String?,
      height: map['height']?.toDouble() as double?,
      weight: map['weight']?.toDouble() as double?,
      eyeColor: map['eyeColor'] as String?,
      hair: map['hair'] != null ? Hair.fromMap(map['hair']) : null,
      ip: map['ip'] as String?,
      address: map['address'] != null ? Address.fromMap(map['address']) : null,
      macAddress: map['macAddress'] as String?,
      university: map['university'] as String?,
      bank: map['bank'] != null ? Bank.fromMap(map['bank']) : null,
      company: map['company'] != null ? Company.fromMap(map['company']) : null,
      ein: map['ein'] as String?,
      ssn: map['ssn'] as String?,
      userAgent: map['userAgent'] as String?,
      crypto: map['crypto'] != null ? Crypto.fromMap(map['crypto']) : null,
      role: map['role'] as String?,

    );
  }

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
