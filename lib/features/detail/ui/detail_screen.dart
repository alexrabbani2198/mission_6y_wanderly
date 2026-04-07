import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wanderly/features/detail/model/detail_model.dart';
import 'package:wanderly/features/detail/providers/detail_provider.dart';

class DetailScreen extends ConsumerWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final detailState = ref.watch(detailProvider);

    return detailState.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('Terjadi kesalahan: $error'))),
      data: (data) {
        final destination = data.selectedDestination;

        return Scaffold(
          backgroundColor: const Color(0xFFEFF7FA),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _headerSection(context, ref, destination),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 18),
                        _infoRow(theme, destination),
                        const SizedBox(height: 24),
                        Text(
                          'Detail',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          destination.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF4F4F4F),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 28),
                        _priceSection(theme, context),
                        const SizedBox(height: 20),
                        _hotelHeader(theme, destination),
                        const SizedBox(height: 12),
                        _hotelList(destination.hotels),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                  _footerSection(theme),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _headerSection(
    BuildContext context,
    WidgetRef ref,
    DestinationDetail destination,
  ) {
    return SizedBox(
      height: 315,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(destination.image, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.18),
                  Colors.black.withValues(alpha: 0.10),
                  Colors.black.withValues(alpha: 0.35),
                ],
              ),
            ),
          ),
          Positioned(
            top: 14,
            left: 14,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: InkWell(
              onTap: () {
                ref.read(detailProvider.notifier).toggleFavorite();
              },
              child: Icon(
                destination.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
          Positioned(
            left: 28,
            bottom: 120,
            child: Text(
              destination.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(ThemeData theme, DestinationDetail destination) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _infoItem(
            icon: Icons.location_on,
            title: destination.location,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _infoItem(
            icon: Icons.person,
            label: 'Visitor',
            title: destination.visitors,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _infoItem(
            icon: Icons.star,
            label: 'Rating',
            title: destination.rating,
            iconColor: Colors.deepOrange,
          ),
        ),
      ],
    );
  }

  Widget _infoItem({
    required IconData icon,
    required String title,
    String? label,
    Color iconColor = Colors.black54,
  }) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFFE7E2E2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: label == null
              ? Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                  overflow: TextOverflow.ellipsis,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _priceSection(ThemeData theme, BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final detailData = ref.watch(detailProvider).value;
        final destination = detailData?.selectedDestination;

        return Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Trip Price',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF9A8E8E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    destination?.price ?? '-',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 115,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF246BFD),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => Navigator.pushNamed(context, '/book'),
                child: const Text(
                  'Lets go',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _hotelHeader(ThemeData theme, DestinationDetail destination) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5ECEC),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'Hotel nearest ${destination.title}',
        textAlign: TextAlign.center,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _hotelList(List<HotelInfo> hotels) {
    if (hotels.isEmpty) {
      return const Text('Belum ada hotel terdekat.');
    }

    return Row(
      children: hotels
          .map(
            (hotel) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: hotel == hotels.first ? 12 : 0),
                child: _HotelCard(
                  image: hotel.image,
                  title: hotel.title,
                  rating: hotel.rating,
                  price: hotel.price,
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _footerSection(ThemeData theme) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/logo.png', width: 110),
          const SizedBox(height: 18),
          Text(
            'Enjoy your trip with glorious serve\nfrom harijumat.co!',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.black,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Jl. Raya Pajajaran No.88, Kel. Tanah Sareal, Kec.\nBogor Tengah, Kota Bogor, Jawa Barat, 16127,\nIndonesia',
            style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.35),
          ),
          const SizedBox(height: 12),
          const Text(
            '+62-891827-23293',
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Perusahaan',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
              Icon(Icons.arrow_forward, size: 22),
            ],
          ),
          const SizedBox(height: 6),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Komunitas',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
              Icon(Icons.arrow_forward, size: 22),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.black38),
          const SizedBox(height: 14),
          const Row(
            children: [
              _SocialCircle(icon: Icons.business),
              SizedBox(width: 10),
              _SocialCircle(icon: Icons.camera_alt_outlined),
              SizedBox(width: 10),
              _SocialCircle(icon: Icons.alternate_email),
              SizedBox(width: 10),
              _SocialCircle(icon: Icons.facebook),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '@2026 Kwetiau Siram All Rights\nReserved',
            style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.2),
          ),
        ],
      ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final String image;
  final String title;
  final String rating;
  final String price;

  const _HotelCard({
    required this.image,
    required this.title,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              image,
              height: 84,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.star, size: 12, color: Colors.deepOrange),
              const SizedBox(width: 4),
              Text(
                rating,
                style: const TextStyle(fontSize: 10, color: Colors.black87),
              ),
              const Spacer(),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialCircle extends StatelessWidget {
  final IconData icon;

  const _SocialCircle({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black54),
      ),
      child: Icon(icon, size: 20, color: Colors.black87),
    );
  }
}
