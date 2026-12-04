class AppText {
  static String tr(bool en, String ar, String english) => en ? english : ar;
  static String city(bool en, String city) => en ? (city == 'الرياض' ? 'Riyadh' : 'Al Kharj') : city;
  static const Map<String, String> categoryNames = {
    'أثاث ومنزل': 'Home & Furniture',
    'كتب وإلكترونيات': 'Books & Electronics',
    'إلكترونيات': 'Electronics',
    'سوبرماركت': 'Supermarkets',
    'مقاهي': 'Cafés',
    'مطاعم': 'Restaurants',
    'صيدليات': 'Pharmacies',
  };
  static String category(bool en, String ar, String english) =>
      en ? (categoryNames[ar] ?? english) : ar;
}
