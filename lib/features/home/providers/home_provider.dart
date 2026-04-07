import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wanderly/features/home/model/home_model.dart';
import 'package:wanderly/features/home/services/home_hive_service.dart';

final homeProvider = StateNotifierProvider<HomeNotifier, AsyncValue<HomeState>>(
  (ref) => HomeNotifier(),
);

class HomeNotifier extends StateNotifier<AsyncValue<HomeState>> {
  HomeNotifier() : super(const AsyncLoading()) {
    loadHome();
  }

  final HomeHiveService _homeHiveService = HomeHiveService();
  final Uuid _uuid = const Uuid();

  Future<void> loadHome() async {
    try {
      final savedPlans = _homeHiveService.getResumePlans();
      final savedNavIndex = _homeHiveService.getBottomNavIndex();

      final defaultPlans = savedPlans.isNotEmpty
          ? savedPlans
          : const [
              ResumeTripPlan(
                id: 'default-kyoto',
                title: 'Kyoto Exploration',
                image: 'assets/images/homes/explore.png',
                progress: 0.12,
              ),
            ];

      state = AsyncData(
        HomeState(
          selectedBottomNavIndex: savedNavIndex,
          resumePlans: defaultPlans,
          topRates: const [
            TopRateDestination(
              image: 'assets/images/homes/busan.png',
              text: 'Busan, South Korean',
            ),
            TopRateDestination(
              image: 'assets/images/homes/bangkok.png',
              text: 'Bangkok, Thailand',
            ),
          ],
          populars: const [
            PopularDestination(
              image: 'assets/images/homes/pop_kyoto.png',
              label: 'Kyoto',
            ),
            PopularDestination(
              image: 'assets/images/homes/pop_bali.png',
              label: 'Bali',
            ),
            PopularDestination(
              image: 'assets/images/homes/pop_ny.png',
              label: 'New York',
            ),
            PopularDestination(
              image: 'assets/images/homes/pop_london.png',
              label: 'London',
            ),
            PopularDestination(
              image: 'assets/images/homes/pop_busan.png',
              label: 'Busan',
            ),
          ],
          curatedTrips: const [
            CuratedTrip(
              image: 'assets/images/homes/cur_1.png',
              title: 'Dramatic Limesstone Island',
              description: 'Halong Bay, Vietnam',
            ),
            CuratedTrip(
              image: 'assets/images/homes/cur_2.png',
              title: 'The Iconic White and Blue',
              description: 'Santorini, Greece',
            ),
            CuratedTrip(
              image: 'assets/images/homes/cur_3.png',
              title: 'Iconic Urban Energy',
              description: 'New York, USA',
            ),
            CuratedTrip(
              image: 'assets/images/homes/cur_4.png',
              title: 'Nature, Culture and Beach',
              description: 'Bali, Indonesia',
            ),
          ],
        ),
      );

      await _homeHiveService.saveResumePlans(defaultPlans);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> changeBottomNav(int index) async {
    final current = state.value;
    if (current == null) return;

    final updated = current.copyWith(selectedBottomNavIndex: index);
    state = AsyncData(updated);
    await _homeHiveService.saveBottomNavIndex(index);
  }

  Future<void> addResumePlan({
    required String title,
    required String image,
    double progress = 0,
  }) async {
    final current = state.value;
    if (current == null) return;

    final newPlan = ResumeTripPlan(
      id: _uuid.v4(),
      title: title,
      image: image,
      progress: progress,
    );

    final updatedPlans = [...current.resumePlans, newPlan];
    state = AsyncData(current.copyWith(resumePlans: updatedPlans));
    await _homeHiveService.saveResumePlans(updatedPlans);
  }

  Future<void> updateResumeProgress({
    required String id,
    required double progress,
  }) async {
    final current = state.value;
    if (current == null) return;

    final updatedPlans = current.resumePlans
        .map((plan) => plan.id == id ? plan.copyWith(progress: progress) : plan)
        .toList();

    state = AsyncData(current.copyWith(resumePlans: updatedPlans));
    await _homeHiveService.saveResumePlans(updatedPlans);
  }

  Future<void> deleteResumePlan(String id) async {
    final current = state.value;
    if (current == null) return;

    final updatedPlans = current.resumePlans
        .where((plan) => plan.id != id)
        .toList();

    state = AsyncData(current.copyWith(resumePlans: updatedPlans));
    await _homeHiveService.saveResumePlans(updatedPlans);
  }
}
