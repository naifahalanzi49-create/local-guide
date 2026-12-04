import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_text.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  runApp(LocalGuideApp(preferences: preferences));
}

class LocalGuideApp extends StatefulWidget {
  final SharedPreferences preferences;
  const LocalGuideApp({super.key, required this.preferences});
  @override State<LocalGuideApp> createState() => _LocalGuideAppState();
}

class _LocalGuideAppState extends State<LocalGuideApp> {
  ThemeMode mode = ThemeMode.system;
  late bool english;
  @override
  void initState() {
    super.initState();
    english = widget.preferences.getBool('english') ?? true;
  }
  int page = 0;
  final Set<String> favorites = <String>{};
  void changeTheme(bool dark) => setState(() => mode = dark ? ThemeMode.dark : ThemeMode.light);
  Future<void> changeLanguage(bool en) async {
    setState(() => english = en);
    await widget.preferences.setBool('english', en);
  }
  void toggleFavorite(String id) => setState(() { if (!favorites.add(id)) favorites.remove(id); });
  @override Widget build(BuildContext context) {
    String tr(String ar, String en) => AppText.tr(english, ar, en);
    final dark = mode == ThemeMode.dark;
    return MaterialApp(
      title: 'Local Guide', debugShowCheckedModeBanner: false,
      locale: Locale(english ? 'en' : 'ar'),
      builder: (context, child) => Directionality(
        textDirection: english ? TextDirection.ltr : TextDirection.rtl, child: child!),
      themeMode: mode,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF176B61),
        scaffoldBackgroundColor: const Color(0xFFF6F8F6),
        cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero)),
      darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF66C9B6)),
      home: Scaffold(
        body: IndexedStack(index: page, children: [
          HomeScreen(favorites: favorites, onFavorite: toggleFavorite,
            darkMode: dark, onThemeChanged: changeTheme, english: english),
          ProfileScreen(favorites: favorites, english: english),
          SettingsScreen(darkMode: dark, onThemeChanged: changeTheme,
            english: english, onLanguageChanged: changeLanguage),
        ]),
        bottomNavigationBar: NavigationBar(selectedIndex: page,
          onDestinationSelected: (index) => setState(() => page = index),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.explore_outlined),
              selectedIcon: const Icon(Icons.explore), label: tr('استكشاف', 'Explore')),
            NavigationDestination(icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person), label: tr('ملفي', 'Profile')),
            NavigationDestination(icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings), label: tr('الإعدادات', 'Settings')),
          ]),
      ),
    );
  }
}
