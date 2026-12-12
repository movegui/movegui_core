import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

extension ModuleTypeUIExtension on ModuleType {
  IconData get icon {
    return switch (this) {
      ModuleType.laundry => Icons.local_laundry_service_outlined,

      ModuleType.restaurant => Icons.restaurant_outlined,

      ModuleType.pharmacy => Icons.local_pharmacy_outlined,

      ModuleType.pastry => Icons.bakery_dining_outlined,

      ModuleType.superMarket => Icons.shopping_cart_outlined,

      ModuleType.supplier => Icons.inventory_2_outlined,

      ModuleType.professional => Icons.business_center_outlined,

      ModuleType.delivery => Icons.delivery_dining_outlined,

      ModuleType.kpi => Icons.dashboard_rounded,

      ModuleType.order_status => Icons.query_stats_rounded,
      ModuleType.last_order => Icons.receipt_long,
      ModuleType.service => Icons.dashboard_customize_rounded,
      ModuleType.activity => Icons.inbox_rounded,
      ModuleType.alert => Icons.notifications_active_rounded,
      ModuleType.link => Icons.bolt,
      ModuleType.order => Icons.receipt_long_rounded,

      ModuleType.other => Icons.apps_outlined,
    };
  }

  Color get color {
    return switch (this) {
      ModuleType.laundry => Colors.blue,

      ModuleType.restaurant => Colors.deepOrange,

      ModuleType.pharmacy => Colors.green,

      ModuleType.pastry => Colors.orange,

      ModuleType.superMarket => Colors.indigo,

      ModuleType.supplier => Colors.brown,

      ModuleType.professional => Colors.blueGrey,

      ModuleType.delivery => Colors.teal,

      ModuleType.kpi => Colors.blue,

      ModuleType.other => Colors.grey,

      // Dashboard
      ModuleType.order_status => Colors.deepPurple,
      ModuleType.last_order => Colors.teal,
      ModuleType.service => Colors.indigo,
      ModuleType.activity => Colors.blueGrey,
      ModuleType.alert => Colors.deepOrange,
      ModuleType.link => Colors.amber,
      ModuleType.order => Colors.deepPurple,
    };
  }
}
