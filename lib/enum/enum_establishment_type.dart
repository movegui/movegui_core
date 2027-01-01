import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/enum/enum_config_type.dart';
import 'package:movegui_core/enum/enum_organization.dart';

enum EstablishmentType {
  laundry(module: ConfigType.laundry, nameKey: 'module_pressing_name'),
  pastry(module: ConfigType.pastry, nameKey: 'module_pastry_name'),
  supplier(module: ConfigType.supplier, nameKey: 'module_supplier_name'),
  professional(
    module: ConfigType.professional,
    nameKey: 'module_professional_name',
  ),
  superMarket(
    module: ConfigType.superMarket,
    nameKey: 'module_super_market_name',
  ),
  pharmacy(module: ConfigType.pharmacy, nameKey: 'module_pharmacy_name'),
  restaurant(module: ConfigType.restaurant, nameKey: 'module_restaurant_name'),
  devivery(
    module: ConfigType.driver,
    nameKey: 'module_delivery_name',
    organization: Organization.Movegui_Admin,
  ),
  other(module: ConfigType.other, nameKey: 'module_other_name');

  final ConfigType module;
  final String nameKey;
  final Organization organization;

  const EstablishmentType({
    required this.module,
    required this.nameKey,
    this.organization = Organization.Establishment,
  });

  String get collectionName {
    return switch (this) {
      EstablishmentType.laundry => MoveGuiCollections.COLLECTION_PRESSINGS,

      EstablishmentType.restaurant => MoveGuiCollections.COLLECTION_RESTAURANTS,

      EstablishmentType.pastry => MoveGuiCollections.COLLECTION_PASTRIES,

      EstablishmentType.professional =>
        MoveGuiCollections.COLLECTION_PROFESSIONNELS,

      EstablishmentType.superMarket =>
        MoveGuiCollections.COLLECTION_SUPER_MARKETS,

      EstablishmentType.supplier => MoveGuiCollections.COLLECTION_SUPPLIERS,

      EstablishmentType.pharmacy => MoveGuiCollections.COLLECTION_PHARMACIES,
      EstablishmentType.devivery => MoveGuiCollections.COLLECTION_DELIVERIES,

      EstablishmentType.other => '',
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'module': module.name,
      'nameKey': nameKey,
      'collectionName': collectionName,
      'organization': organization.name,
    };
  }

  static EstablishmentType fromJson(dynamic json) {
    if (json == null) {
      return EstablishmentType.other;
    }

    dynamic rawValue = json;

    if (json is Map) {
      rawValue = json['module'] ?? json['establishmentType'] ?? json['name'];
    }

    if (rawValue is! String) {
      return EstablishmentType.other;
    }

    return EstablishmentType.values.firstWhere(
      (type) => type.module.name == rawValue,
      orElse: () => EstablishmentType.other,
    );
  }
}
