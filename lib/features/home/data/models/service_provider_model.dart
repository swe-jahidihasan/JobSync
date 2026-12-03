class ServiceProviderModel {
  final String id;
  final String name;
  final String profession;
  final double rating;
  final String price;
  final String image;
  final int reviewCount;

  const ServiceProviderModel({
    required this.id,
    required this.name,
    required this.profession,
    required this.rating,
    required this.price,
    required this.image,
    this.reviewCount = 0,
  });
}
