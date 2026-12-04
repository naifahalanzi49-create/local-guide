
class Business {
  final String id;
  final String city;
  final String nameAr;
  final String categoryAr;
  final String descriptionAr;
  final bool verifiedBranch;
  final String name;
  final String category;
  final String area;
  final String description;
  final String? hours;
  final String? phone;
  final String icon;
  final String address;
  final String addressAr;
  final String addressEn;
  final double? rating;
  final bool featured;
  final String? sourceUrl;
  final String? imageUrl;

  const Business({
    required this.id,
    required this.city,
    required this.nameAr,
    required this.categoryAr,
    required this.descriptionAr,
    required this.verifiedBranch,
    required this.name,
    required this.category,
    required this.area,
    required this.description,
    required this.hours,
    required this.phone,
    required this.icon,
    required this.address,
    required this.addressAr,
    required this.addressEn,
    required this.rating,
    required this.featured,
    this.sourceUrl,
    this.imageUrl,
  });

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        id: json['id'] as String,
        city: json['city'] as String? ?? 'الرياض',
        nameAr: json['nameAr'] as String? ?? json['name'] as String,
        categoryAr: json['categoryAr'] as String? ?? json['category'] as String,
        descriptionAr: json['descriptionAr'] as String? ?? json['description'] as String,
        verifiedBranch: json['verifiedBranch'] as bool? ?? false,
        name: json['name'] as String,
        category: json['category'] as String,
        area: json['area'] as String,
        description: json['description'] as String,
        hours: json['hours'] as String?,
        phone: json['phone'] as String?,
        icon: json['icon'] as String,
        address: json['address'] as String,
        addressAr: json['addressAr'] as String? ?? json['address'] as String,
        addressEn: json['addressEn'] as String? ?? json['address'] as String,
        rating: (json['rating'] as num?)?.toDouble(),
        featured: json['featured'] as bool,
        sourceUrl: json['sourceUrl'] as String?,
        imageUrl: json['imageUrl'] as String?,
      );
}
