import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wanderly/features/book/model/booking_model.dart';
import 'package:wanderly/features/book/providers/booking_provider.dart';
import 'package:wanderly/features/home/providers/home_provider.dart';

class BookingListScreen extends ConsumerWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingState = ref.watch(bookingProvider);

    return bookingState.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('Terjadi kesalahan: $error'))),
      data: (data) {
        return Scaffold(
          backgroundColor: const Color(0xFFEFF7FA),
          bottomNavigationBar: _BookingsBottomNav(ref: ref),
          appBar: AppBar(
            title: const Text('My Bookings'),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
          ),
          body: data.bookings.isEmpty
              ? const Center(child: Text('Belum ada booking yang dibuat.'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: data.bookings.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final booking = data.bookings[index];

                    return _BookingCard(
                      booking: booking,
                      onCancel: booking.status == 'confirmed'
                          ? () async {
                              await ref
                                  .read(bookingProvider.notifier)
                                  .cancelBooking(booking.id);

                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Booking dibatalkan'),
                                  ),
                                );
                              }
                            }
                          : null,
                      onDelete: () async {
                        final confirmed = await showDialog<bool>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Hapus transaksi?'),
                            content: const Text(
                              'Data booking akan dihapus permanen.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text('Batal'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text('Hapus'),
                              ),
                            ],
                          ),
                        );

                        if (confirmed == true) {
                          await ref
                              .read(bookingProvider.notifier)
                              .deleteBooking(booking.id);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Booking dihapus')),
                            );
                          }
                        }
                      },
                    );
                  },
                ),
        );
      },
    );
  }
}

class _BookingCard extends StatelessWidget {
  final BookingItem booking;
  final VoidCallback? onCancel;
  final VoidCallback onDelete;

  const _BookingCard({
    required this.booking,
    required this.onCancel,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isCancelled = booking.status == 'cancelled';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  booking.destinationImage,
                  width: 82,
                  height: 82,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.destinationTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking.destinationLocation,
                      style: const TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${booking.month} ${booking.year} • ${booking.travelerCount} traveler',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text('Contact: ${booking.contactName}'),
          Text('Phone: ${booking.contactPhone}'),
          if (booking.note.isNotEmpty) Text('Note: ${booking.note}'),
          const SizedBox(height: 8),
          Text(
            'Activities: ${booking.activities.isEmpty ? 'No additional activities' : booking.activities.map((e) => e.title).join(', ')}',
          ),
          const SizedBox(height: 8),
          Text(
            'Price: ${booking.tripPrice}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isCancelled
                      ? Colors.red.shade50
                      : Colors.green.shade50,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  booking.status.toUpperCase(),
                  style: TextStyle(
                    color: isCancelled ? Colors.red : Colors.green,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              if (onCancel != null)
                TextButton(onPressed: onCancel, child: const Text('Cancel')),
              TextButton(onPressed: onDelete, child: const Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}

class _BookingsBottomNav extends StatelessWidget {
  final WidgetRef ref;

  const _BookingsBottomNav({required this.ref});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEAEAEA))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: () {
              ref.read(homeProvider.notifier).changeBottomNav(0);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            },
            icon: const Icon(Icons.home_filled, color: Color(0xFF8C9AE6)),
          ),
          IconButton(
            onPressed: () {
              ref.read(homeProvider.notifier).changeBottomNav(1);
            },
            icon: const Icon(Icons.search, color: Color(0xFF8C9AE6)),
          ),
          IconButton(
            onPressed: () {
              ref.read(homeProvider.notifier).changeBottomNav(2);
            },
            icon: const Icon(Icons.send_outlined, color: Color(0xFF8C9AE6)),
          ),
          IconButton(
            onPressed: () {
              ref.read(homeProvider.notifier).changeBottomNav(3);
            },
            icon: const Icon(Icons.person_outline, color: Color(0xFF8C9AE6)),
          ),
        ],
      ),
    );
  }
}
