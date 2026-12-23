import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_user_role.dart';

extension UserRoleExtension on UserRole {
  IconData get icon => switch (this) {
    UserRole.SuperAdmin => Icons.admin_panel_settings,
    UserRole.Admin => Icons.security,
    UserRole.Owner => Icons.workspace_premium,
    UserRole.Manager => Icons.manage_accounts,
    UserRole.Employe => Icons.badge,
    UserRole.Support => Icons.support_agent,
    UserRole.Driver => Icons.local_shipping,
    UserRole.User => Icons.person,
    UserRole.Guest => Icons.person_outline,
  };

  Color get color => switch (this) {
    UserRole.SuperAdmin => const Color(0xFF8B1E24),
    UserRole.Admin => const Color(0xFF3949AB),
    UserRole.Owner => const Color(0xFF7B1FA2),
    UserRole.Manager => const Color(0xFF00897B),
    UserRole.Employe => const Color(0xFF1976D2),
    UserRole.Support => const Color(0xFF0288D1),
    UserRole.Driver => const Color(0xFFEF6C00),
    UserRole.User => const Color(0xFF607D8B),
    UserRole.Guest => const Color(0xFF9E9E9E),
  };
}
