import 'package:flutter_test/flutter_test.dart';
import 'package:movegui_core/enum/enum_activity_type.dart';
import 'package:movegui_core/models/dashboard/recent_activities_model.dart';

final _createdAt = DateTime.utc(2025, 1, 2, 3, 4).toIso8601String();
void main() {
  group('Recent Activities Test', () {
    test('Recent Activities Model', () {
      final json = {
        'id': 'recent-1',
        'name': 'Recent',
        'createdAt': _createdAt,
        'establishmentType': {
          'module': 'laundry',
          'nameKey': 'module_pressing_name',
        },
        'activityType': ActivityType.establishment.name,
        'status': ActivityStatus.cancelled.name,
        'title': 'Creation Laundry',
        'reference': '00#201',
      };
      final recent = RecentActivitiesModel.fromjson(json);
      expect(recent.name, 'Recent');
    });
  });
}
