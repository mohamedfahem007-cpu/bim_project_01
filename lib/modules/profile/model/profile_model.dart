class ProfileModel {
  final String id;
  final String name;
  final String category;
  final String subCategory;

  final String? coverImageUrl;
  final String? logoImageUrl;

  final String phone;
  final String whatsapp;
  final String about;

  final String country;
  final String city;

  final double? distanceKm;

  final String profileCode; // ← المهم جداً

  final bool isFollowing;

  final String? facebook;
  final String? instagram;
  final String? tiktok;
  final String? website;

  ProfileModel({
    required this.id,
    required this.name,
    required this.category,
    required this.subCategory,
    required this.coverImageUrl,
    required this.logoImageUrl,
    required this.phone,
    required this.whatsapp,
    required this.about,
    required this.country,
    required this.city,
    required this.distanceKm,
    required this.profileCode,
    required this.isFollowing,
    this.facebook,
    this.instagram,
    this.tiktok,
    this.website,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'].toString(),
      name: json['name'] ?? "",
      category: json['category'] ?? "",
      subCategory: json['sub_category'] ?? "",
      coverImageUrl: json['cover_image'],
      logoImageUrl: json['logo_image'],
      phone: json['phone'] ?? "",
      whatsapp: json['whatsapp'] ?? "",
      about: json['about'] ?? "",
      country: json['country'] ?? "",
      city: json['city'] ?? "",
      distanceKm: json['distance_km'] != null
          ? double.tryParse(json['distance_km'].toString())
          : null,
      profileCode: json['profile_code'] ?? "",
      isFollowing: json['is_following'] == 1,
      facebook: json['facebook'],
      instagram: json['instagram'],
      tiktok: json['tiktok'],
      website: json['website'],
    );
  }
}
