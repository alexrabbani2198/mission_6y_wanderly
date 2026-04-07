import 'package:hive/hive.dart';
import 'package:wanderly/features/home/model/home_model.dart';

class HomeHiveService {
  static const String _boxName = 'homeBox';
  static const String _resumePlansKey = 'resume_plans';
  static const String _bottomNavIndexKey = 'bottom_nav_index';

  Box get _box => Hive.box(_boxName);

  List<ResumeTripPlan> getResumePlans() {
    final rawPlans = _box.get(_resumePlansKey, defaultValue: <dynamic>[]);

    if (rawPlans is! List) return [];

    return rawPlans
        .map(
          (item) =>
              ResumeTripPlan.fromMap(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }

  Future<void> saveResumePlans(List<ResumeTripPlan> plans) async {
    await _box.put(_resumePlansKey, plans.map((plan) => plan.toMap()).toList());
  }

  int getBottomNavIndex() {
    final value = _box.get(_bottomNavIndexKey, defaultValue: 0);
    return value is int ? value : 0;
  }

  Future<void> saveBottomNavIndex(int index) async {
    await _box.put(_bottomNavIndexKey, index);
  }
}
