import 'package:flutter/material.dart';
import '../app_text.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/business.dart';
import '../widgets/business_visual.dart';

class DetailsScreen extends StatefulWidget {
  final bool english;
  final Business business;
  final Set<String> favorites;
  final ValueChanged<String> onFavorite;
  const DetailsScreen({super.key, required this.business, required this.favorites, required this.onFavorite, required this.english});
  @override State<DetailsScreen> createState() => _DetailsScreenState();
}
class _DetailsScreenState extends State<DetailsScreen> {
  Future<void> open(String url) async {
    try {
      final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      if (!ok && mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(widget.english ? 'Unable to open link' : 'تعذر فتح الرابط')));
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(widget.english ? 'Unable to open link' : 'تعذر فتح الرابط')));
    }
  }
  @override Widget build(BuildContext context) {
    final b = widget.business;
    final t = Theme.of(context);
    final en = widget.english;
    String tr(String ar, String english) => AppText.tr(en, ar, english);
    final maps = Uri.https('www.google.com', '/maps/search/', {'api':'1', 'query':'${b.name} ${b.city} Saudi Arabia'}).toString();
    return Scaffold(appBar: AppBar(title: Text(tr('تفاصيل المكان', 'Place details'))),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 820),
        child: ListView(children: [
          SizedBox(height: 235, child: Hero(tag: 'business-${b.id}', child: BusinessVisual(business: b))),
          Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Text(en ? b.name : b.nameAr, style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
              IconButton(tooltip: tr('المفضلة', 'Favorites'), onPressed: () => setState(() => widget.onFavorite(b.id)),
                icon: Icon(widget.favorites.contains(b.id) ? Icons.favorite : Icons.favorite_border))]),
            Text('${AppText.category(en, b.categoryAr, b.category)} • ${AppText.city(en, b.city)}', style: t.textTheme.titleMedium),
            const SizedBox(height: 18),
            Text(en ? b.description : b.descriptionAr, style: t.textTheme.bodyLarge),
            const SizedBox(height: 16),
            Card(child: ListTile(leading: const Icon(Icons.info_outline),
              title: Text(tr('تنبيه عن دقة البيانات', 'Listing accuracy')),
              subtitle: Text(b.verifiedBranch ? tr('تحقق من ساعات العمل قبل الزيارة.', 'Check opening hours before visiting.') :
                tr('هذا إدراج استكشافي للعلامة التجارية. لم يتم تأكيد وجود فرع محدد في هذه المدينة.', 'Exploratory brand listing. A specific branch in this city has not been confirmed.')))),
            const SizedBox(height: 14),
            ListTile(leading: const Icon(Icons.location_on_outlined), title: Text(tr('الموقع', 'Location')),
              subtitle: Text(en ? b.addressEn : b.addressAr)),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () => open(maps),
              icon: const Icon(Icons.map_outlined), label: Text(tr('البحث في خرائط Google', 'Search on Google Maps')))),
            const SizedBox(height: 9),
            if (b.sourceUrl != null) SizedBox(width: double.infinity, child: OutlinedButton.icon(
              onPressed: () => open(b.sourceUrl!), icon: const Icon(Icons.language),
              label: Text(tr('الموقع الرسمي', 'Official website')))),
            const SizedBox(height: 16),
            Text(tr('الصور توضيحية للفئة وليست صورًا مؤكدة للفرع. يتطلب عرضها اتصالًا بالإنترنت.', 'Images illustrate categories and may not show the actual branch. Internet is required.'),
              style: const TextStyle(fontSize: 12)),
          ])),
        ]))));
  }
}
