import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_establishment_role.dart';

extension EstablishementRoleExtension on EstablishmentRole {
  IconData get icon {
    return switch (this) {
      EstablishmentRole.owner => Icons.workspace_premium,
      EstablishmentRole.manager => Icons.manage_accounts,
      EstablishmentRole.driver => Icons.local_shipping,
      EstablishmentRole.employe => Icons.badge,
      EstablishmentRole.support => Icons.support_agent,
      EstablishmentRole.user => Icons.person,
      EstablishmentRole.guest => Icons.person_outline,
    };
  }

  Color get color {
    return switch (this) {
      EstablishmentRole.owner => const Color(0xFF7B1FA2),
      EstablishmentRole.manager => const Color(0xFF00897B),
      EstablishmentRole.employe => const Color(0xFF1976D2),
      EstablishmentRole.support => const Color(0xFF0288D1),
      EstablishmentRole.driver => const Color(0xFFEF6C00),
      EstablishmentRole.user => const Color(0xFF607D8B),
      EstablishmentRole.guest => const Color(0xFF9E9E9E),
    };
  }
}
