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
      OrderStatus.pending => Color(0xFFD97706),
      OrderStatus.inProgress => Color(0xFF2563EB),
      OrderStatus.accepted => Color(0xFF16A34A),
      OrderStatus.assigned => Color(0xFF6366F1),
      OrderStatus.processing => Color(0xFF9333EA),
      OrderStatus.delivered => Color(0xFF0D9488),
      OrderStatus.completed => Color(0xFF15803D),
      OrderStatus.picked => Color(0xFF64748B),
      OrderStatus.cancelled => Color(0xFFDC2626),
    };
  }
}
