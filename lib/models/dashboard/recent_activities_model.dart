import 'package:movegui_core/enum/enum_activity_type.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/models/model.dart';

class RecentActivitiesModel extends Model {
  final EstablishmentType establishmentType;
  final ActivityStatus status;
  final String title;
  final String reference;
  final Map<String, dynamic> metadata;
  final ActivityType activityType;

  RecentActivitiesModel({
    required this.establishmentType,
    required this.status,
    required this.title,
    required this.metadata,
    required super.id,
    required super.name,
    required super.createdAt,
    super.description,
    required this.activityType,
    required this.reference,
  });

  factory RecentActivitiesModel.fromjson(Map<String, dynamic> json) {
    return RecentActivitiesModel(
      establishmentType: EstablishmentType.fromJson(json['establishmentType']),

      status: ActivityStatus.values.firstWhere(
        (status) => status.name == json['status'],
        orElse: () => ActivityStatus.other,
      ),

      title: json['title'],
      metadata: Map<String, dynamic>.from(json['metadata'] as Map? ?? {}),
      id: json['id'],
      name: json['name'],
      reference: json['reference'],
      createdAt: json['createdAt'] != null
          ? Model.parseDateTime(json['createdAt'])
          : DateTime.now(),

      activityType: ActivityType.values.firstWhere(
        (activityType) => activityType.name == json['activityType'],
        orElse: () => ActivityType.other,
      ),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    'establishmentType': establishmentType.toJson(),
    'activityType': activityType,
    'title': title,
    'metadata': metadata,
    'status': status.name,
    'reference': reference,
  };
}
