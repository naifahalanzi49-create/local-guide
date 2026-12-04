import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_guide/main.dart';
import 'package:local_guide/screens/home_screen.dart';
import 'package:local_guide/screens/profile_screen.dart';
import 'package:local_guide/screens/settings_screen.dart';

void main() {
  testWidgets('Tabs use Navigator routes and settings update immediately', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(LocalGuideApp(preferences: prefs));
    await tester.pump();
    expect(find.byType(HomeScreen), findsOneWidget);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    final settings = tester.element(find.byType(SettingsScreen));
    expect(ModalRoute.of(settings)?.settings.name, '/settings');
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode, ThemeMode.dark);
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(ModalRoute.of(tester.element(find.byType(ProfileScreen)))?.settings.name, '/profile');
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
