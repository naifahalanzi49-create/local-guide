import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/business.dart';

class BusinessRepository {
  // Verified local directory records; official websites require internet access.
  Future<List<Business>> loadBusinesses() async {
    final source = await rootBundle.loadString('assets/data/businesses.json');
    final rows = jsonDecode(source) as List<dynamic>;
    return rows.map((row) => Business.fromJson(row as Map<String, dynamic>)).toList();
  }

  Future<List<Map<String, dynamic>>> loadUsers() async {
    final source = await rootBundle.loadString('assets/data/users.json');
    return (jsonDecode(source) as List<dynamic>)
        .map((row) => row as Map<String, dynamic>).toList();
  }
}
