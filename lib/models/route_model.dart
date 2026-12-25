import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';

class RouteModel {
  final String title;
  final String route;
  final Set<PlatformPermission> platformPermissions;
  final Set<EstablishmentPermission> establishmentPermissions;

  RouteModel({
    required this.title,
    required this.platformPermissions,
    required this.establishmentPermissions,
    required this.route,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RouteModel &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          route == other.route &&
          platformPermissions.containsAll(other.platformPermissions) &&
          establishmentPermissions.containsAll(other.establishmentPermissions);

  @override
  int get hashCode => '$route $title'.hashCode;
}
