import 'package:flutter_test/flutter_test.dart';
import 'package:local_guide/models/business.dart';

void main() {
  test('Business.fromJson parses sample record', () {
    final business = Business.fromJson({
      'id': 'b1', 'name': 'Demo', 'category': 'Cafe', 'area': 'Riyadh',
      'description': 'Sample', 'hours': '09:00–20:00', 'phone': '000',
      'icon': 'coffee', 'address': 'Sample address', 'rating': 4.5,
      'featured': true,
    });
    expect(business.name, 'Demo');
    expect(business.rating, 4.5);
    expect(business.featured, isTrue);
  });
}
