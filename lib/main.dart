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
  final ChangeNotifier updates = ChangeNotifier();
  final DemoProfileSession profileSession = DemoProfileSession();
  @override
  void dispose() {
    updates.dispose();
    super.dispose();
  }
  final Set<String> favorites = <String>{};
  void changeTheme(bool dark) {
    setState(() => mode = dark ? ThemeMode.dark : ThemeMode.light);
    updates.notifyListeners();
  }
  Future<void> changeLanguage(bool en) async {
    setState(() => english = en);
    updates.notifyListeners();
    await widget.preferences.setBool('english', en);
  }
  void toggleFavorite(String id) {
    setState(() { if (!favorites.add(id)) favorites.remove(id); });
    updates.notifyListeners();
  }
  @override Widget build(BuildContext context) {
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
      home: _destination(0),
    );
  }

  // Each tab is a real Navigator route. Home remains beneath secondary routes.
  Widget _destination(int page) => ListenableBuilder(
    listenable: updates,
    builder: (context, _) {
      String tr(String ar, String en) => AppText.tr(english, ar, en);
      final dark = Theme.of(context).brightness == Brightness.dark;
      final Widget screen = switch (page) {
        1 => ProfileScreen(favorites: favorites, english: english, session: profileSession),
        2 => SettingsScreen(darkMode: dark, onThemeChanged: changeTheme,
          english: english, onLanguageChanged: changeLanguage),
        _ => HomeScreen(favorites: favorites, onFavorite: toggleFavorite,
          darkMode: dark, onThemeChanged: changeTheme, english: english),
      };
      return Scaffold(
        body: screen,
        bottomNavigationBar: NavigationBar(
          selectedIndex: page,
          onDestinationSelected: (index) {
            if (index == page) return;
            final navigator = Navigator.of(context);
            if (index == 0) {
              navigator.popUntil((route) => route.isFirst);
              return;
            }
            final route = MaterialPageRoute<void>(
              settings: RouteSettings(name: index == 1 ? '/profile' : '/settings'),
              builder: (_) => _destination(index),
            );
            if (page == 0) {
              navigator.push(route);
            } else {
              navigator.pushReplacement(route);
            }
          },
          destinations: [
            NavigationDestination(icon: const Icon(Icons.explore_outlined),
              selectedIcon: const Icon(Icons.explore), label: tr('استكشاف', 'Explore')),
            NavigationDestination(icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person), label: tr('ملفي', 'Profile')),
            NavigationDestination(icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings), label: tr('الإعدادات', 'Settings')),
          ],
        ),
      );
    },
  );
}
