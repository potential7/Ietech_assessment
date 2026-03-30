class Salon {
  final String id;
  final String name;
  final String categories;
  final String distance;
  final double rating;
  final String imageUrl;
  final double price;

  Salon({
    required this.id,
    required this.name,
    required this.categories,
    required this.distance,
    required this.rating,
    required this.imageUrl,
    required this.price,
  });
}

final List<Salon> dummySalons = [
  Salon(
    id: 's1',
    name: 'Viva Salon',
    categories: 'Hair · Makeup · Nails · Lashes',
    distance: '8km',
    rating: 4.5,
    price: 150.00,
    imageUrl: 'assets/images/salon.png',
  ),
  Salon(
    id: 's2',
    name: 'Dadi’s Makeover',
    categories: 'Hair · Makeup · Nails · Lashes',
    distance: '8km',
    rating: 4.5,
    price: 85.00,
    imageUrl: 'assets/images/nails.png',
  ),
  Salon(
    id: 's3',
    name: 'Dadi’s Makeover',
    categories: 'Hair · Makeup · Nails · Lashes',
    distance: '8km',
    rating: 4.5,
    price: 85.00,
    imageUrl: 'assets/images/nails.png',
  ),
];
