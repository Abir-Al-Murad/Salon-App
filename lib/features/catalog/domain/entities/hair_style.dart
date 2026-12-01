const String customHairStyleId = 'custom';

class HairStyle {
  const HairStyle({required this.id, required this.name, required this.imageUrl});
  final String id;
  final String name;
  final String imageUrl;
}

class ServiceDetails {
  const ServiceDetails({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.minutes,
    this.hairStyles = const [],
  });
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final num price;
  final int minutes;
  final List<HairStyle> hairStyles;
}