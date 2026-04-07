import 'package:hive/hive.dart';
import 'package:wanderly/features/book/model/booking_model.dart';

class BookingHiveService {
  static const String _boxName = 'bookingBox';
  static const String _bookingsKey = 'bookings';

  Box get _box => Hive.box(_boxName);

  List<BookingItem> getBookings() {
    final rawBookings = _box.get(_bookingsKey, defaultValue: <dynamic>[]);

    if (rawBookings is! List) return [];

    return rawBookings
        .map(
          (item) => BookingItem.fromMap(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }

  Future<void> saveBookings(List<BookingItem> bookings) async {
    await _box.put(
      _bookingsKey,
      bookings.map((booking) => booking.toMap()).toList(),
    );
  }
}
