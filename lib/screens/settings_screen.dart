import 'package:flutter/material.dart';
import '../app_text.dart';

class SettingsScreen extends StatelessWidget {
  final bool darkMode;
  final ValueChanged<bool> onThemeChanged;
  final bool english;
  final ValueChanged<bool> onLanguageChanged;
  const SettingsScreen({super.key, required this.darkMode, required this.onThemeChanged,
    required this.english, required this.onLanguageChanged});
  @override Widget build(BuildContext context) {
    String tr(String ar, String en) => AppText.tr(english, ar, en);
    return Scaffold(appBar: AppBar(title: Text(tr('الإعدادات', 'Settings'))),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(padding: const EdgeInsets.all(18), children: [
          Text(tr('تخصيص التطبيق', 'Personalize your experience'),
            style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr('لغة التطبيق', 'App language'),
                style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              SegmentedButton<bool>(segments: const [
                ButtonSegment(value: false, label: Text('العربية')),
                ButtonSegment(value: true, label: Text('English')),
              ], selected: {english}, onSelectionChanged: (value) => onLanguageChanged(value.first)),
            ]))),
          const SizedBox(height: 12),
          Card(child: SwitchListTile(secondary: const Icon(Icons.dark_mode_outlined),
            title: Text(tr('الوضع الداكن', 'Dark mode')),
            subtitle: Text(tr('تغيير مظهر التطبيق', 'Change the app appearance')),
            value: darkMode, onChanged: onThemeChanged)),
          const SizedBox(height: 16),
          Card(child: ListTile(leading: const Icon(Icons.info_outline),
            title: Text(tr('عن دليلنا', 'About Local Guide')),
            subtitle: Text(tr('الإصدار 3.4 التجريبي • الرياض والخرج',
              'Version 3.4 prototype • Riyadh & Al Kharj')))),
          const SizedBox(height: 8),
          Text(tr('تُعرض بعض العلامات التجارية لأغراض الاستكشاف فقط. تحقق من وجود الفرع قبل الزيارة.',
            'Some brand listings are exploratory. Confirm the branch exists before visiting.'),
            style: Theme.of(context).textTheme.bodySmall),
        ]))));
  }
}
