class BookingActivity {
  final String title;
  final String iconKey;
  final bool isSelected;

  const BookingActivity({
    required this.title,
    required this.iconKey,
    this.isSelected = false,
  });

  BookingActivity copyWith({String? title, String? iconKey, bool? isSelected}) {
    return BookingActivity(
      title: title ?? this.title,
      iconKey: iconKey ?? this.iconKey,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'iconKey': iconKey, 'isSelected': isSelected};
  }

  factory BookingActivity.fromMap(Map<String, dynamic> map) {
    return BookingActivity(
      title: map['title']?.toString() ?? '',
      iconKey: map['iconKey']?.toString() ?? '',
      isSelected: map['isSelected'] == true,
    );
  }
}

class BookingItem {
  final String id;
  final String destinationTitle;
  final String destinationLocation;
  final String destinationImage;
  final String tripPrice;
  final String month;
  final String year;
  final int travelerCount;
  final String contactName;
  final String contactPhone;
  final String note;
  final List<BookingActivity> activities;
  final DateTime createdAt;
  final String status;

  const BookingItem({
    required this.id,
    required this.destinationTitle,
    required this.destinationLocation,
    required this.destinationImage,
    required this.tripPrice,
    required this.month,
    required this.year,
    required this.travelerCount,
    required this.contactName,
    required this.contactPhone,
    required this.note,
    required this.activities,
    required this.createdAt,
    required this.status,
  });

  BookingItem copyWith({
    String? id,
    String? destinationTitle,
    String? destinationLocation,
    String? destinationImage,
    String? tripPrice,
    String? month,
    String? year,
    int? travelerCount,
    String? contactName,
    String? contactPhone,
    String? note,
    List<BookingActivity>? activities,
    DateTime? createdAt,
    String? status,
  }) {
    return BookingItem(
      id: id ?? this.id,
      destinationTitle: destinationTitle ?? this.destinationTitle,
      destinationLocation: destinationLocation ?? this.destinationLocation,
      destinationImage: destinationImage ?? this.destinationImage,
      tripPrice: tripPrice ?? this.tripPrice,
      month: month ?? this.month,
      year: year ?? this.year,
      travelerCount: travelerCount ?? this.travelerCount,
      contactName: contactName ?? this.contactName,
      contactPhone: contactPhone ?? this.contactPhone,
      note: note ?? this.note,
      activities: activities ?? this.activities,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'destinationTitle': destinationTitle,
      'destinationLocation': destinationLocation,
      'destinationImage': destinationImage,
      'tripPrice': tripPrice,
      'month': month,
      'year': year,
      'travelerCount': travelerCount,
      'contactName': contactName,
      'contactPhone': contactPhone,
      'note': note,
      'activities': activities.map((e) => e.toMap()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'status': status,
    };
  }

  factory BookingItem.fromMap(Map<String, dynamic> map) {
    final rawActivities = map['activities'];

    return BookingItem(
      id: map['id']?.toString() ?? '',
      destinationTitle: map['destinationTitle']?.toString() ?? '',
      destinationLocation: map['destinationLocation']?.toString() ?? '',
      destinationImage: map['destinationImage']?.toString() ?? '',
      tripPrice: map['tripPrice']?.toString() ?? '',
      month: map['month']?.toString() ?? '',
      year: map['year']?.toString() ?? '',
      travelerCount: (map['travelerCount'] as num?)?.toInt() ?? 1,
      contactName: map['contactName']?.toString() ?? '',
      contactPhone: map['contactPhone']?.toString() ?? '',
      note: map['note']?.toString() ?? '',
      activities: rawActivities is List
          ? rawActivities
                .map(
                  (item) => BookingActivity.fromMap(
                    Map<String, dynamic>.from(item as Map),
                  ),
                )
                .toList()
          : [],
      createdAt:
          DateTime.tryParse(map['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      status: map['status']?.toString() ?? 'confirmed',
    );
  }
}

class BookingFormState {
  final String? selectedMonth;
  final String? selectedYear;
  final int travelerCount;
  final String contactName;
  final String contactPhone;
  final String note;
  final List<BookingActivity> activities;

  const BookingFormState({
    required this.selectedMonth,
    required this.selectedYear,
    required this.travelerCount,
    required this.contactName,
    required this.contactPhone,
    required this.note,
    required this.activities,
  });

  BookingFormState copyWith({
    String? selectedMonth,
    String? selectedYear,
    int? travelerCount,
    String? contactName,
    String? contactPhone,
    String? note,
    List<BookingActivity>? activities,
    bool clearMonth = false,
    bool clearYear = false,
  }) {
    return BookingFormState(
      selectedMonth: clearMonth ? null : (selectedMonth ?? this.selectedMonth),
      selectedYear: clearYear ? null : (selectedYear ?? this.selectedYear),
      travelerCount: travelerCount ?? this.travelerCount,
      contactName: contactName ?? this.contactName,
      contactPhone: contactPhone ?? this.contactPhone,
      note: note ?? this.note,
      activities: activities ?? this.activities,
    );
  }
}

class BookingState {
  final BookingFormState form;
  final List<BookingItem> bookings;

  const BookingState({required this.form, required this.bookings});

  BookingState copyWith({BookingFormState? form, List<BookingItem>? bookings}) {
    return BookingState(
      form: form ?? this.form,
      bookings: bookings ?? this.bookings,
    );
  }
}
