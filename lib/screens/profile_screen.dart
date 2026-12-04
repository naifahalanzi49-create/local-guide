import 'package:flutter/material.dart';
import '../app_text.dart';

// Demo identity is retained across routes, but never persisted to disk.
class DemoProfileSession {
  String? name;
  String? email;
}

class ProfileScreen extends StatefulWidget {
  final Set<String> favorites;
  final bool english;
  final DemoProfileSession session;
  const ProfileScreen({super.key, required this.favorites, required this.english, required this.session});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? get _displayName => widget.session.name;
  String? get _displayEmail => widget.session.email;

  String tr(String ar, String en) => AppText.tr(widget.english, ar, en);

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      widget.session.name = _name.text.trim();
      widget.session.email = _email.text.trim();
    });
    FocusScope.of(context).unfocus();
  }

  void _signOut() {
    setState(() {
      widget.session.name = null;
      widget.session.email = null;
      _name.clear();
      _email.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final signedIn = _displayName != null;
    return Scaffold(
      appBar: AppBar(title: Text(tr('الملف الشخصي', 'Profile'))),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset('assets/branding/app_icon.png', width: 100, height: 100),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(signedIn ? _displayName! : tr('مرحبًا بك في دليلنا', 'Welcome to Local Guide'),
                  textAlign: TextAlign.center, style: theme.textTheme.headlineSmall),
              ),
              const SizedBox(height: 8),
              Center(child: Text(signedIn ? _displayEmail! :
                tr('سجّل بياناتك لتجربة الملف الشخصي', 'Enter your details to try the profile'),
                textAlign: TextAlign.center)),
              const SizedBox(height: 24),
              if (!signedIn) ...[
                Card(child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Form(
                    key: _formKey,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Text(tr('تسجيل الدخول (نسخة تجريبية)', 'Sign in (demo)'),
                        style: theme.textTheme.titleLarge),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _name,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: tr('الاسم', 'Name'),
                          prefixIcon: const Icon(Icons.person_outline),
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                          ? tr('الرجاء إدخال الاسم', 'Please enter your name') : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          labelText: tr('البريد الإلكتروني', 'Email address'),
                          prefixIcon: const Icon(Icons.email_outlined),
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) {
                          final value = v?.trim() ?? '';
                          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)) {
                            return tr('أدخل بريدًا إلكترونيًا صحيحًا', 'Enter a valid email address');
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: _signIn,
                        icon: const Icon(Icons.login),
                        label: Text(tr('دخول تجريبي', 'Demo sign in')),
                      ),
                    ]),
                  ),
                )),
              ] else ...[
                Card(child: ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(tr('تم الدخول في الوضع التجريبي', 'Signed in to demo mode')),
                  subtitle: Text(tr('هذه ليست مصادقة حقيقية', 'This is not real authentication')),
                )),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _signOut,
                  icon: const Icon(Icons.logout),
                  label: Text(tr('تسجيل الخروج', 'Sign out')),
                ),
              ],
              const SizedBox(height: 16),
              Card(child: ListTile(
                leading: const Icon(Icons.favorite_outline),
                title: Text(tr('الأماكن المفضلة', 'Favorite places')),
                subtitle: Text(tr('${widget.favorites.length} مكان محفوظ',
                  '${widget.favorites.length} saved places')),
              )),
              const SizedBox(height: 12),
              Card(child: ListTile(
                leading: const Icon(Icons.location_city_outlined),
                title: Text(tr('المدن المتاحة', 'Available cities')),
                subtitle: Text(tr('الرياض والخرج', 'Riyadh and Al Kharj')),
              )),
              const SizedBox(height: 18),
              Text(tr(
                'تنبيه: الدخول تجريبي على هذا الجهاز فقط، ولا ينشئ حسابًا ولا يتحقق من البريد الإلكتروني. لا تُدخل كلمة مرور.',
                'Note: Demo sign-in works only in this app session. It does not create an account or verify email. Do not enter a password.'),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
