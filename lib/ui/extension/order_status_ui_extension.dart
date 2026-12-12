import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_order_status.dart';

extension OrderStatusUiExtension on OrderStatus {
  IconData get icon {
    return switch (this) {
      OrderStatus.pending => Icons.schedule_rounded,
      OrderStatus.inProgress => Icons.sync_rounded,
      OrderStatus.accepted => Icons.check_circle_outline_rounded,
      OrderStatus.assigned => Icons.assignment_ind_rounded,
      OrderStatus.processing => Icons.settings_rounded,
      OrderStatus.delivered => Icons.local_shipping_rounded,
      OrderStatus.completed => Icons.task_alt_rounded,
      OrderStatus.picked => Icons.inventory_2_rounded,
      OrderStatus.cancelled => Icons.cancel_outlined,
    };
  }

  Color get color {
    return switch (this) {
      OrderStatus.pending => Colors.orange,
      OrderStatus.inProgress => Colors.blue,
      OrderStatus.accepted => Colors.lightGreen,
      OrderStatus.assigned => Colors.indigo,
      OrderStatus.processing => Colors.deepPurple,
      OrderStatus.delivered => Colors.teal,
      OrderStatus.completed => Colors.green,
      OrderStatus.picked => Colors.blueGrey,
      OrderStatus.cancelled => Colors.red,
    };
  }
}
