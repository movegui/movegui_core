import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';

class RouteModel {
  final String title;
  final Set<PlatformPermission> platformPermissions;
  final Set<EstablishmentPermission> establishmentPermissions;

  RouteModel({
    required this.title,
    required this.platformPermissions,
    required this.establishmentPermissions,
  });
}
