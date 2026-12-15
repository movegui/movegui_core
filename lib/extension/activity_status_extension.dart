import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_activity_type.dart';

extension ActivityStatusExtension on ActivityStatus {
  IconData get icon {
    return switch (this) {
      ActivityStatus.created => Icons.shopping_bag_outlined,
      ActivityStatus.updated => Icons.refresh_rounded,
      ActivityStatus.completed => Icons.check_circle_outline,
      ActivityStatus.processing => Icons.refresh_rounded,
      ActivityStatus.registed => throw Icons.person_add_alt_1,
      ActivityStatus.paid => Icons.payments_outlined,
      ActivityStatus.cancelled => Icons.cancel,
      ActivityStatus.other => Icons.outbox_outlined,
    };
  }

  Color get color {
    return switch (this) {
      ActivityStatus.created => const Color(0xFF3985C5),
      ActivityStatus.updated => const Color(0xFF7462B8),
      ActivityStatus.completed => const Color(0xFF399968),
      ActivityStatus.processing => const Color(0xFFC58B24),
      ActivityStatus.registed => const Color(0xFF9870B9),
      ActivityStatus.paid => const Color(0xFF399968),
      ActivityStatus.cancelled => const Color(0xFFCC625B),
      ActivityStatus.other => Colors.grey,
    };
  }
}
