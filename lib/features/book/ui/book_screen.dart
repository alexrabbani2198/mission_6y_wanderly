import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wanderly/features/book/model/booking_model.dart';
import 'package:wanderly/features/book/providers/booking_provider.dart';
import 'package:wanderly/features/detail/providers/detail_provider.dart';
import 'package:wanderly/features/home/providers/home_provider.dart';

class BookScreen extends ConsumerStatefulWidget {
  const BookScreen({super.key});

  @override
  ConsumerState<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends ConsumerState<BookScreen> {
  final TextEditingController contactNameController = TextEditingController();
  final TextEditingController contactPhoneController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  @override
  void dispose() {
    contactNameController.dispose();
    contactPhoneController.dispose();
    noteController.dispose();
    super.dispose();
  }

  Future<void> _submitBooking() async {
    ref
        .read(bookingProvider.notifier)
        .updateContactName(contactNameController.text);
    ref
        .read(bookingProvider.notifier)
        .updateContactPhone(contactPhoneController.text);
    ref.read(bookingProvider.notifier).updateNote(noteController.text);

    final success = await ref.read(bookingProvider.notifier).createBooking();

    if (!mounted) return;

    if (success) {
      final detailData = ref.read(detailProvider).value;
      final destination = detailData?.selectedDestination;

      if (destination != null) {
        await ref
            .read(homeProvider.notifier)
            .addResumePlan(
              title: destination.title,
              image: 'assets/images/homes/explore.png',
              progress: 0.2,
            );
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Booking berhasil dibuat')));

      Navigator.pushNamedAndRemoveUntil(
        context,
        '/bookings',
        (route) => route.settings.name == '/home',
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi data booking terlebih dahulu')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookingState = ref.watch(bookingProvider);
    final detailState = ref.watch(detailProvider);

    return bookingState.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('Terjadi kesalahan: $error'))),
      data: (data) {
        final form = data.form;
        final destination = detailState.value?.selectedDestination;

        if (contactNameController.text.isEmpty && form.contactName.isNotEmpty) {
          contactNameController.text = form.contactName;
        }

        if (contactPhoneController.text.isEmpty &&
            form.contactPhone.isNotEmpty) {
          contactPhoneController.text = form.contactPhone;
        }

        if (noteController.text.isEmpty && form.note.isNotEmpty) {
          noteController.text = form.note;
        }

        return Scaffold(
          backgroundColor: const Color(0xFFEFF7FA),
          bottomNavigationBar: _BookingBottomNav(ref: ref),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _headerSection(context),
                  const SizedBox(height: 20),

                  if (destination != null) ...[
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              destination.image,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  destination.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  destination.location,
                                  style: const TextStyle(color: Colors.black54),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Price: ${destination.price}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  const Text(
                    'Pick up a date!',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: form.selectedMonth,
                          hint: const Text('Month'),
                          items: BookingNotifier.months.map((month) {
                            return DropdownMenuItem<String>(
                              value: month,
                              child: Text(month),
                            );
                          }).toList(),
                          onChanged: (value) {
                            ref
                                .read(bookingProvider.notifier)
                                .updateSelectedMonth(value);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: form.selectedYear,
                          hint: const Text('Year'),
                          items: BookingNotifier.years.map((year) {
                            return DropdownMenuItem<String>(
                              value: year,
                              child: Text(year),
                            );
                          }).toList(),
                          onChanged: (value) {
                            ref
                                .read(bookingProvider.notifier)
                                .updateSelectedYear(value);
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Traveler',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            ref
                                .read(bookingProvider.notifier)
                                .updateTravelerCount(form.travelerCount - 1);
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Expanded(
                          child: Text(
                            '${form.travelerCount} Traveler',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            ref
                                .read(bookingProvider.notifier)
                                .updateTravelerCount(form.travelerCount + 1);
                          },
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Contact Person',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: contactNameController,
                    decoration: InputDecoration(
                      hintText: 'Full name',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: contactPhoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: 'Phone number',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Additional Note',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: noteController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Any special request?',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Center(
                    child: SizedBox(
                      width: 160,
                      child: Text(
                        'Add to Itinerary',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Add Activities',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _categoryGrid(
                    activities: form.activities,
                    onToggle: (title) {
                      ref.read(bookingProvider.notifier).toggleActivity(title);
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _submitBooking,
                      child: const Text(
                        'Book Now',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _headerSection(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0XFF1865F5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(
          children: [
            Icon(Icons.arrow_back, color: Colors.white),
            SizedBox(width: 5),
            Text('back', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  Widget _categoryGrid({
    required List<BookingActivity> activities,
    required ValueChanged<String> onToggle,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final item = activities[index];
        final isSelected = item.isSelected;

        return InkWell(
          onTap: () => onToggle(item.title),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFDCE7FF)
                  : const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF1865F5)
                    : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _iconFromKey(item.iconKey),
                  size: 60,
                  color: Colors.black87,
                ),
                const SizedBox(height: 18),
                Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  IconData _iconFromKey(String key) {
    switch (key) {
      case 'camera':
        return Icons.add_a_photo_outlined;
      case 'cafe':
        return Icons.local_cafe_outlined;
      case 'celebration':
        return Icons.celebration_outlined;
      case 'apartment':
        return Icons.apartment_outlined;
      case 'shopping':
        return Icons.shopping_bag_outlined;
      case 'cinema':
        return Icons.desktop_windows_outlined;
      case 'park':
        return Icons.park_outlined;
      case 'museum':
        return Icons.museum_outlined;
      default:
        return Icons.travel_explore;
    }
  }
}

class _BookingBottomNav extends StatelessWidget {
  final WidgetRef ref;

  const _BookingBottomNav({required this.ref});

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
              Navigator.pushNamed(context, '/bookings');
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
