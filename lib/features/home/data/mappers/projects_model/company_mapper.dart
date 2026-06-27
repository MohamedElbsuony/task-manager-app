import 'package:task_manager/features/home/data/mappers/projects_model/address_mapper.dart';

import '../../models/projects_model/company.dart';
import '../../../domain/entities/projects_model/company_entity.dart';

extension CompanyMapper on CompanyEntity {
  Company toModel() {
    return Company(
      department: department,
      name: name,
      title: title,
      address: address?.toModel(),
    );
  }
}
