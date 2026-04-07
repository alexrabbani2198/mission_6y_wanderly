import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wanderly/features/detail/model/detail_model.dart';
import 'package:wanderly/features/detail/services/detail_hive_service.dart';

final detailProvider =
    StateNotifierProvider<DetailNotifier, AsyncValue<DetailState>>(
      (ref) => DetailNotifier(),
    );

class DetailNotifier extends StateNotifier<AsyncValue<DetailState>> {
  DetailNotifier() : super(const AsyncLoading()) {
    loadDetail();
  }

  final DetailHiveService _detailHiveService = DetailHiveService();

  Future<void> loadDetail() async {
    try {
      final savedDestination = _detailHiveService.getSelectedDestination();

      final destination =
          savedDestination ??
          DestinationDetail(
            id: 'golden-pavilion',
            title: 'Golden Pavillion',
            location: 'Kyoto, Japon',
            image: 'assets/images/details/golden_pavilion.jpg',
            description:
                "Embark on a tranquil journey to Japan's iconic Kinkaku-ji Temple, also known as the Golden Pavilion. Set against the serene backdrop of Kyoto's lush gardens and calm ponds, this Zen Buddhist temple radiates golden beauty and deep historical and spiritual significance. Wander along peaceful pathways while admiring the harmonious blend of nature and architecture, intricate details, and the temple's timeless cultural charm.",
            visitors: '65.034',
            rating: '8.5/10',
            price: '¥500',
            hotels: const [
              HotelInfo(
                image: 'assets/images/details/hotel_1.png',
                title: 'Urbon Hotel Kyoto Nijo Premium',
                rating: '4.1/5',
                price: '¥7.500',
              ),
              HotelInfo(
                image: 'assets/images/details/hotel_2.jpg',
                title: 'Roku Kyoto resort by Hilton',
                rating: '4.5/5',
                price: '¥131.000',
              ),
            ],
          );

      state = AsyncData(DetailState(selectedDestination: destination));

      await _detailHiveService.saveSelectedDestination(destination);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> setSelectedDestination(DestinationDetail destination) async {
    final updated = DetailState(selectedDestination: destination);
    state = AsyncData(updated);
    await _detailHiveService.saveSelectedDestination(destination);
  }

  Future<void> toggleFavorite() async {
    final current = state.value;
    if (current == null) return;

    final updatedDestination = current.selectedDestination.copyWith(
      isFavorite: !current.selectedDestination.isFavorite,
    );

    state = AsyncData(
      current.copyWith(selectedDestination: updatedDestination),
    );

    await _detailHiveService.saveSelectedDestination(updatedDestination);
  }
}
