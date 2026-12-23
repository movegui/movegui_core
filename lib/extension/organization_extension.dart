import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_organization.dart';

extension OrganizationExtension on Organization {
  IconData get icon => switch (this) {
    Organization.Movegui_Admin => Icons.admin_panel_settings,
    Organization.Movegui => Icons.business,
    Organization.Establishment => Icons.storefront,
    Organization.Partner => Icons.handshake,
  };

  Color get color => switch (this) {
    Organization.Movegui_Admin => const Color(0xFF8B1E24),
    Organization.Movegui => const Color(0xFF3949AB),
    Organization.Establishment => const Color(0xFF00897B),
    Organization.Partner => const Color(0xFFEF6C00),
  };
}
