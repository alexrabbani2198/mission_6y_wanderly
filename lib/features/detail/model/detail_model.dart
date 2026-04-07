class HotelInfo {
  final String image;
  final String title;
  final String rating;
  final String price;

  const HotelInfo({
    required this.image,
    required this.title,
    required this.rating,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {'image': image, 'title': title, 'rating': rating, 'price': price};
  }

  factory HotelInfo.fromMap(Map<String, dynamic> map) {
    return HotelInfo(
      image: map['image']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      rating: map['rating']?.toString() ?? '',
      price: map['price']?.toString() ?? '',
    );
  }
}

class DestinationDetail {
  final String id;
  final String title;
  final String location;
  final String image;
  final String description;
  final String visitors;
  final String rating;
  final String price;
  final List<HotelInfo> hotels;
  final bool isFavorite;

  const DestinationDetail({
    required this.id,
    required this.title,
    required this.location,
    required this.image,
    required this.description,
    required this.visitors,
    required this.rating,
    required this.price,
    required this.hotels,
    this.isFavorite = false,
  });

  DestinationDetail copyWith({
    String? id,
    String? title,
    String? location,
    String? image,
    String? description,
    String? visitors,
    String? rating,
    String? price,
    List<HotelInfo>? hotels,
    bool? isFavorite,
  }) {
    return DestinationDetail(
      id: id ?? this.id,
      title: title ?? this.title,
      location: location ?? this.location,
      image: image ?? this.image,
      description: description ?? this.description,
      visitors: visitors ?? this.visitors,
      rating: rating ?? this.rating,
      price: price ?? this.price,
      hotels: hotels ?? this.hotels,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'location': location,
      'image': image,
      'description': description,
      'visitors': visitors,
      'rating': rating,
      'price': price,
      'hotels': hotels.map((hotel) => hotel.toMap()).toList(),
      'isFavorite': isFavorite,
    };
  }

  factory DestinationDetail.fromMap(Map<String, dynamic> map) {
    final rawHotels = map['hotels'];

    return DestinationDetail(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      location: map['location']?.toString() ?? '',
      image: map['image']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      visitors: map['visitors']?.toString() ?? '',
      rating: map['rating']?.toString() ?? '',
      price: map['price']?.toString() ?? '',
      hotels: rawHotels is List
          ? rawHotels
                .map(
                  (item) =>
                      HotelInfo.fromMap(Map<String, dynamic>.from(item as Map)),
                )
                .toList()
          : [],
      isFavorite: map['isFavorite'] == true,
    );
  }
}

class DetailState {
  final DestinationDetail selectedDestination;

  const DetailState({required this.selectedDestination});

  DetailState copyWith({DestinationDetail? selectedDestination}) {
    return DetailState(
      selectedDestination: selectedDestination ?? this.selectedDestination,
    );
  }
}
