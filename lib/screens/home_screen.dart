import 'package:flutter/material.dart';
import '../app_text.dart';
import '../models/business.dart';
import '../services/business_repository.dart';
import '../widgets/business_visual.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  final Set<String> favorites;
  final ValueChanged<String> onFavorite;
  final bool english;
  final bool darkMode;
  final ValueChanged<bool> onThemeChanged;
  const HomeScreen({super.key, required this.favorites, required this.onFavorite,
    required this.darkMode, required this.onThemeChanged, required this.english});
  @override State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  late final Future<List<Business>> businesses = BusinessRepository().loadBusinesses();
  String city = 'الرياض';
  String category = 'الكل';
  String query = '';
  bool savedOnly = false;
  final TextEditingController _searchController = TextEditingController();
  @override void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  void details(Business b) => Navigator.of(context).push(MaterialPageRoute<void>(
    settings: const RouteSettings(name: '/details'),
    builder: (_) => DetailsScreen(business: b, favorites: widget.favorites, onFavorite: widget.onFavorite, english: widget.english)));
  @override Widget build(BuildContext context) {
    final t = Theme.of(context);
    final en = widget.english;
    String tr(String ar, String english) => AppText.tr(en, ar, english);
    return Scaffold(
      appBar: AppBar(title: Text(tr('دليلنا', 'Local Guide'), style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [IconButton(tooltip: tr('الوضع الداكن', 'Dark mode'), onPressed: () => widget.onThemeChanged(!widget.darkMode),
          icon: Icon(widget.darkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined))]),
      body: FutureBuilder<List<Business>>(future: businesses, builder: (context, snapshot) {
        if (snapshot.hasError) return Center(child: Text(tr('تعذر تحميل البيانات. أعد تشغيل التطبيق.', 'Unable to load places. Restart the app.')));
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final all = snapshot.data!.where((b) => b.city == city).toList();
        final categories = ['الكل', ...{for (final b in all) b.categoryAr}];
        final categoryLabels = <String, String>{for (final b in all) b.categoryAr: AppText.category(true, b.categoryAr, b.category)};
        final found = all.where((b) =>
          (category == 'الكل' || b.categoryAr == category) &&
          (!savedOnly || widget.favorites.contains(b.id)) &&
          '${b.nameAr} ${b.name} ${b.categoryAr} ${b.category} ${b.city} ${b.area} ${b.addressAr} ${b.addressEn}'.toLowerCase().contains(query.toLowerCase())).toList();
        return LayoutBuilder(builder: (context, constraints) => Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
            Container(padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF146B60), Color(0xFF258B7C)]),
                borderRadius: BorderRadius.circular(26)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr('اكتشف الأماكن حولك', 'Discover great places'), style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800)),
                const SizedBox(height: 7),
                Text(tr('الرياض والخرج • دليل المحلات والخدمات', 'Riyadh & Al Kharj • Places and services'), style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 16),
                SegmentedButton<String>(segments: [
                  ButtonSegment(value: 'الرياض', label: Text(en ? 'Riyadh' : 'الرياض'), icon: Icon(Icons.location_city)),
                  ButtonSegment(value: 'الخرج', label: Text(en ? 'Al Kharj' : 'الخرج'), icon: Icon(Icons.place_outlined))],
                  selected: {city}, onSelectionChanged: (v) => setState(() { city = v.first; category = 'الكل'; }),
                  style: ButtonStyle(backgroundColor: WidgetStateProperty.resolveWith((states) =>
                    states.contains(WidgetState.selected) ? Colors.white : const Color(0xFFB9DCD5)),
                    foregroundColor: const WidgetStatePropertyAll(Color(0xFF125E55)))),
              ])),
            const SizedBox(height: 18),
            TextField(key: ValueKey(en), controller: _searchController, onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(hintText: tr('ابحث عن محل أو تصنيف...', 'Search for a place or category...'),
                prefixIcon: const Icon(Icons.search), filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: BorderSide.none))),
            const SizedBox(height: 13),
            SizedBox(height: 46, child: ListView(scrollDirection: Axis.horizontal,
              children: categories.map((c) => Padding(padding: const EdgeInsets.only(left: 8),
                child: ChoiceChip(label: Text(c == 'الكل' ? tr('الكل', 'All') : (en ? (categoryLabels[c] ?? c) : c)), selected: category == c,
                  onSelected: (_) => setState(() => category = c)))).toList())),
            Row(children: [Expanded(child: Text(tr('${found.length} مكانًا', '${found.length} places'), style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
              FilterChip(label: Text(tr('المفضلة', 'Favorites')), avatar: const Icon(Icons.favorite_border, size: 17),
                selected: savedOnly, onSelected: (v) => setState(() => savedOnly = v))]),
            const SizedBox(height: 8),
            Text(tr('بعض النتائج علامات تجارية استكشافية وليست فروعًا مؤكدة. تحقق من الموقع الرسمي.', 'Some listings are exploratory brands, not confirmed branches. Check official sources.'),
              style: TextStyle(fontSize: 12)),
            const SizedBox(height: 12),
            if (found.isEmpty) Padding(padding: const EdgeInsets.all(36), child: Center(child: Text(tr('لا توجد نتائج مطابقة', 'No matching places')))),
            ...found.map((b) => Padding(padding: const EdgeInsets.only(bottom: 15),
              child: Card(clipBehavior: Clip.antiAlias, child: InkWell(onTap: () => details(b),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(height: 155, width: double.infinity,
                    child: Hero(tag: 'business-${b.id}', child: BusinessVisual(business: b))),
                  Padding(padding: const EdgeInsets.all(15), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [Expanded(child: Text(en ? b.name : b.nameAr,
                      style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
                      IconButton(tooltip: tr('إضافة إلى المفضلة', 'Toggle favorite'), onPressed: () => setState(() => widget.onFavorite(b.id)),
                        icon: Icon(widget.favorites.contains(b.id) ? Icons.favorite : Icons.favorite_border))]),
                    Text('${AppText.category(en, b.categoryAr, b.category)} • ${AppText.city(en, b.city)}'),
                    const SizedBox(height: 7),
                    Row(children: [Icon(b.verifiedBranch ? Icons.verified_outlined : Icons.info_outline,
                      size: 16, color: t.colorScheme.primary), const SizedBox(width: 5),
                      Expanded(child: Text(b.verifiedBranch ? tr('فرع موثق', 'Verified branch') : tr('تحقق من توفر الفرع', 'Confirm branch availability'), style: t.textTheme.bodySmall)),
                      Text(tr('التفاصيل', 'Details'), style: TextStyle(color: t.colorScheme.primary)),
                      const Icon(Icons.chevron_left, size: 18)]),
                  ])),
                ]))))),
          ]))));
      }),
    );
  }
}
