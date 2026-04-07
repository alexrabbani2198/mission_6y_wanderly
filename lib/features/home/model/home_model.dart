class ResumeTripPlan {
  final String id;
  final String title;
  final String image;
  final double progress;

  const ResumeTripPlan({
    required this.id,
    required this.title,
    required this.image,
    required this.progress,
  });

  ResumeTripPlan copyWith({
    String? id,
    String? title,
    String? image,
    double? progress,
  }) {
    return ResumeTripPlan(
      id: id ?? this.id,
      title: title ?? this.title,
      image: image ?? this.image,
      progress: progress ?? this.progress,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'image': image, 'progress': progress};
  }

  factory ResumeTripPlan.fromMap(Map<String, dynamic> map) {
    return ResumeTripPlan(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      image: map['image']?.toString() ?? '',
      progress: (map['progress'] as num?)?.toDouble() ?? 0,
    );
  }
}

class TopRateDestination {
  final String image;
  final String text;

  const TopRateDestination({required this.image, required this.text});
}

class PopularDestination {
  final String image;
  final String label;

  const PopularDestination({required this.image, required this.label});
}

class CuratedTrip {
  final String image;
  final String title;
  final String description;

  const CuratedTrip({
    required this.image,
    required this.title,
    required this.description,
  });
}

class HomeState {
  final int selectedBottomNavIndex;
  final List<ResumeTripPlan> resumePlans;
  final List<TopRateDestination> topRates;
  final List<PopularDestination> populars;
  final List<CuratedTrip> curatedTrips;

  const HomeState({
    required this.selectedBottomNavIndex,
    required this.resumePlans,
    required this.topRates,
    required this.populars,
    required this.curatedTrips,
  });

  HomeState copyWith({
    int? selectedBottomNavIndex,
    List<ResumeTripPlan>? resumePlans,
    List<TopRateDestination>? topRates,
    List<PopularDestination>? populars,
    List<CuratedTrip>? curatedTrips,
  }) {
    return HomeState(
      selectedBottomNavIndex:
          selectedBottomNavIndex ?? this.selectedBottomNavIndex,
      resumePlans: resumePlans ?? this.resumePlans,
      topRates: topRates ?? this.topRates,
      populars: populars ?? this.populars,
      curatedTrips: curatedTrips ?? this.curatedTrips,
    );
  }
}
