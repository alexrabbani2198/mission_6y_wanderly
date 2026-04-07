import 'package:hive/hive.dart';
import 'package:wanderly/features/detail/model/detail_model.dart';

class DetailHiveService {
  static const String _boxName = 'detailBox';
  static const String _selectedDestinationKey = 'selected_destination';

  Box get _box => Hive.box(_boxName);

  DestinationDetail? getSelectedDestination() {
    final rawData = _box.get(_selectedDestinationKey);

    if (rawData == null) return null;

    return DestinationDetail.fromMap(Map<String, dynamic>.from(rawData as Map));
  }

  Future<void> saveSelectedDestination(DestinationDetail destination) async {
    await _box.put(_selectedDestinationKey, destination.toMap());
  }
}
