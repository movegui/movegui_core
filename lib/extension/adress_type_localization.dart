import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/l10n/core_localizations.dart';

extension AdressTypeLocalization on AdressType {
  String localizationName(BuildContext context) {
    final l10n = CoreLocalizations.of(context)!;
    return switch (this) {
      AdressType.home => l10n.address_home_title,
      AdressType.office => l10n.address_office_title,
      AdressType.neighbor => l10n.address_neighbor_title,
      AdressType.other => l10n.address_other_title,
    };
  }
}
