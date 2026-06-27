import 'package:task_manager/features/home/data/mappers/projects_model/address_mapper.dart';
import 'package:task_manager/features/home/data/mappers/projects_model/bank_mapper.dart';
import 'package:task_manager/features/home/data/mappers/projects_model/company_mapper.dart';
import 'package:task_manager/features/home/data/mappers/projects_model/crypto_mapper.dart';
import 'package:task_manager/features/home/data/mappers/projects_model/hair_mapper.dart';

import '../../models/projects_model/users.dart';
import '../../../domain/entities/projects_model/users_entity.dart';

extension UsersMapper on UsersEntity {
  Users toModel() {
    return Users(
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
      hair: hair?.toModel(),
      ip: ip,
      address: address?.toModel(),
      macAddress: macAddress,
      university: university,
      bank: bank?.toModel(),
      company: company?.toModel(),
      ein: ein,
      ssn: ssn,
      userAgent: userAgent,
      crypto: crypto?.toModel(),
      role: role,
    );
  }
}
