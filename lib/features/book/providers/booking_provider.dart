import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wanderly/features/book/model/booking_model.dart';
import 'package:wanderly/features/book/services/booking_hive_service.dart';
import 'package:wanderly/features/detail/providers/detail_provider.dart';

final bookingProvider =
    StateNotifierProvider<BookingNotifier, AsyncValue<BookingState>>(
      (ref) => BookingNotifier(ref),
    );

class BookingNotifier extends StateNotifier<AsyncValue<BookingState>> {
  BookingNotifier(this._ref) : super(const AsyncLoading()) {
    loadBookings();
  }

  final Ref _ref;
  final BookingHiveService _bookingHiveService = BookingHiveService();
  final Uuid _uuid = const Uuid();

  static const List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> years = [
    '2024',
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
    '2031',
    '2032',
    '2033',
    '2034',
    '2035',
  ];

  List<BookingActivity> _defaultActivities() {
    return const [
      BookingActivity(title: 'Sightseeing', iconKey: 'camera'),
      BookingActivity(title: 'Restaurant', iconKey: 'cafe'),
      BookingActivity(title: 'Nightlife', iconKey: 'celebration'),
      BookingActivity(title: 'Hotel', iconKey: 'apartment'),
      BookingActivity(title: 'Shopping', iconKey: 'shopping'),
      BookingActivity(title: 'Cinema', iconKey: 'cinema'),
      BookingActivity(title: 'Park', iconKey: 'park'),
      BookingActivity(title: 'Museum', iconKey: 'museum'),
    ];
  }

  Future<void> loadBookings() async {
    try {
      final bookings = _bookingHiveService.getBookings();

      state = AsyncData(
        BookingState(
          form: BookingFormState(
            selectedMonth: null,
            selectedYear: null,
            travelerCount: 1,
            contactName: '',
            contactPhone: '',
            note: '',
            activities: _defaultActivities(),
          ),
          bookings: bookings,
        ),
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  void updateSelectedMonth(String? month) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(form: current.form.copyWith(selectedMonth: month)),
    );
  }

  void updateSelectedYear(String? year) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(form: current.form.copyWith(selectedYear: year)),
    );
  }

  void updateTravelerCount(int count) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(
        form: current.form.copyWith(travelerCount: count < 1 ? 1 : count),
      ),
    );
  }

  void updateContactName(String value) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(form: current.form.copyWith(contactName: value)),
    );
  }

  void updateContactPhone(String value) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(form: current.form.copyWith(contactPhone: value)),
    );
  }

  void updateNote(String value) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(form: current.form.copyWith(note: value)),
    );
  }

  void toggleActivity(String title) {
    final current = state.value;
    if (current == null) return;

    final updatedActivities = current.form.activities
        .map(
          (activity) => activity.title == title
              ? activity.copyWith(isSelected: !activity.isSelected)
              : activity,
        )
        .toList();

    state = AsyncData(
      current.copyWith(
        form: current.form.copyWith(activities: updatedActivities),
      ),
    );
  }

  Future<bool> createBooking() async {
    final current = state.value;
    if (current == null) return false;

    final detailState = _ref.read(detailProvider).value;
    final destination = detailState?.selectedDestination;

    if (destination == null) return false;

    if (current.form.selectedMonth == null ||
        current.form.selectedYear == null ||
        current.form.contactName.trim().isEmpty ||
        current.form.contactPhone.trim().isEmpty) {
      return false;
    }

    final booking = BookingItem(
      id: _uuid.v4(),
      destinationTitle: destination.title,
      destinationLocation: destination.location,
      destinationImage: destination.image,
      tripPrice: destination.price,
      month: current.form.selectedMonth!,
      year: current.form.selectedYear!,
      travelerCount: current.form.travelerCount,
      contactName: current.form.contactName.trim(),
      contactPhone: current.form.contactPhone.trim(),
      note: current.form.note.trim(),
      activities: current.form.activities
          .where((activity) => activity.isSelected)
          .toList(),
      createdAt: DateTime.now(),
      status: 'confirmed',
    );

    final updatedBookings = [booking, ...current.bookings];

    state = AsyncData(
      current.copyWith(
        bookings: updatedBookings,
        form: BookingFormState(
          selectedMonth: null,
          selectedYear: null,
          travelerCount: 1,
          contactName: '',
          contactPhone: '',
          note: '',
          activities: _defaultActivities(),
        ),
      ),
    );

    await _bookingHiveService.saveBookings(updatedBookings);
    return true;
  }

  Future<void> cancelBooking(String id) async {
    final current = state.value;
    if (current == null) return;

    final updatedBookings = current.bookings
        .map(
          (booking) => booking.id == id
              ? booking.copyWith(status: 'cancelled')
              : booking,
        )
        .toList();

    state = AsyncData(current.copyWith(bookings: updatedBookings));
    await _bookingHiveService.saveBookings(updatedBookings);
  }

  Future<void> deleteBooking(String id) async {
    final current = state.value;
    if (current == null) return;

    final updatedBookings = current.bookings
        .where((booking) => booking.id != id)
        .toList();

    state = AsyncData(current.copyWith(bookings: updatedBookings));
    await _bookingHiveService.saveBookings(updatedBookings);
  }
}
