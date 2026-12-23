import 'package:movegui_core/enum/enum_organization.dart';
import 'package:movegui_core/enum/enum_user_role.dart';

class UserAccessModel {
  final Organization organization;
  final UserRole role;
  final String? establishmentId;

  const UserAccessModel({
    required this.organization,
    required this.role,
    this.establishmentId,
  }) : assert(
         organization != Organization.Establishment ||
             (establishmentId != null && establishmentId != ''),
         'Un établissement doit posséder un establishmentId.',
       );

  Map<String, dynamic> toJson() => {
    'organization': organization.name,
    'role': role.name,
    'establishmentId': establishmentId,
  };

  factory UserAccessModel.fromJson(Map<String, dynamic> json) {
    return UserAccessModel(
      organization: Organization.values.byName(json['organization'] as String),
      role: UserRole.values.byName(json['role'] as String),
      establishmentId: json['establishmentId'] as String?,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAccessModel &&
          organization == other.organization &&
          role == other.role &&
          establishmentId == other.establishmentId;

  @override
  int get hashCode => Object.hash(organization, role, establishmentId);
}
