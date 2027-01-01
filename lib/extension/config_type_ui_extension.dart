import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_config_type.dart';

extension ConfigTypeUiExtension on ConfigType {
  IconData get icon {
    return switch (this) {
      ConfigType.laundry => Icons.local_laundry_service_outlined,
      ConfigType.restaurant => Icons.restaurant_outlined,
      ConfigType.pharmacy => Icons.local_pharmacy_outlined,
      ConfigType.pastry => Icons.bakery_dining_outlined,
      ConfigType.superMarket => Icons.shopping_cart_outlined,
      ConfigType.supplier => Icons.inventory_2_outlined,
      ConfigType.professional => Icons.business_center_outlined,
      ConfigType.other => Icons.settings,
      ConfigType.laundry_service => Icons.local_laundry_service_rounded,
      ConfigType.open_hours => Icons.schedule_rounded,
      ConfigType.configured_service => Icons.design_services,
      ConfigType.owner => Icons.admin_panel_settings,
      ConfigType.manager => Icons.supervisor_account,
      ConfigType.employe => Icons.badge,
      ConfigType.driver => Icons.delivery_dining_outlined,
    };
  }

  Color get color {
    return switch (this) {
      ConfigType.laundry => Color(0xFF2563EB),
      ConfigType.restaurant => Color(0xFFEA580C),
      ConfigType.pharmacy => Color(0xFF16A34A),
      ConfigType.pastry => Color(0xFFD97706),
      ConfigType.superMarket => Color(0xFF7C3AED),
      ConfigType.supplier => Color(0xFF92400E),
      ConfigType.professional => Color(0xFF475569),
      ConfigType.other => Colors.grey,
      ConfigType.laundry_service => Color(0xFF0891B2),
      ConfigType.open_hours => Color(0xFF0F766E),
      ConfigType.configured_service => Color(0xFFA21CAF),
      ConfigType.owner => Colors.blue,
      ConfigType.manager => Colors.purple,
      ConfigType.employe => Colors.green,
      ConfigType.driver => Colors.green,
    };
  }
}
