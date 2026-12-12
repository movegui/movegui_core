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
    };
  }

  Color get color {
    return switch (this) {
      ConfigType.laundry => Colors.blue,
      ConfigType.restaurant => Colors.deepOrange,
      ConfigType.pharmacy => Colors.green,
      ConfigType.pastry => Colors.orange,
      ConfigType.superMarket => Colors.indigo,
      ConfigType.supplier => Colors.brown,
      ConfigType.professional => Colors.blueGrey,
      ConfigType.other => Colors.grey,
      ConfigType.laundry_service => Colors.lightBlue,
      ConfigType.open_hours => Colors.teal,
      ConfigType.configured_service => Colors.purple,
    };
  }
}
