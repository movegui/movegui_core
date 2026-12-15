import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_activity_type.dart';

extension ActvityTypeExtension on ActivityType {
  IconData get icon {
    return switch (this) {
      ActivityType.order => Icons.shopping_bag_outlined,
      ActivityType.establishment => Icons.storefront_outlined,
      ActivityType.user => Icons.people_outline_rounded,
      ActivityType.delivery => Icons.local_shipping_outlined,
      ActivityType.payment => Icons.account_balance_wallet_outlined,
      ActivityType.system => Icons.settings_outlined,
      ActivityType.other => Icons.bolt_rounded,
    };
  }

  Color get color {
    return switch (this) {
      ActivityType.order => Color(0xFFA3171F),
      ActivityType.establishment => Color(0xFF22A447),
      ActivityType.user => Colors.lightBlue,
      ActivityType.delivery => Color(0xFF0891B2),
      ActivityType.payment => Color(0xFF399968),
      ActivityType.system => Color(0xFF64748B),
      ActivityType.other => Color(0xFF7462B8),
    };
  }
}
