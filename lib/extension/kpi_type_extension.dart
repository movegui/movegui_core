import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_kpi_type.dart';

extension KpiTypeExtension on KpiType {
  IconData get icon {
    return switch (this) {
      KpiType.order => Icons.receipt_long,
      KpiType.customer => Icons.people_alt_rounded,
      KpiType.establishment => Icons.store_rounded,
      KpiType.revenue => Icons.monetization_on_rounded,
      KpiType.service => Icons.design_services_outlined,
      KpiType.other => Icons.apps_outlined,
    };
  }

  Color get color {
    return switch (this) {
      KpiType.order => Color(0xFFA3171F),
      KpiType.customer => Colors.lightBlue,
      KpiType.establishment => Color(0xFF22A447),
      KpiType.revenue => Color(0xFFF28C18),
      KpiType.service => Colors.indigo,
      KpiType.other => Colors.grey,
    };
  }
}
