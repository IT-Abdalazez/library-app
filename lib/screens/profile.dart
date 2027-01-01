import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../data/models.dart';
import '../widgets/widgets.dart';
import 'reports.dart';
import 'orders/my_orders_screen.dart';
import 'owner_screen.dart';
import '../data/auth_api.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      AsyncView<AppUser>(load: repo.getUser, builder: (u) => _Form(u));
}

class _Form extends StatefulWidget {
  final AppUser user;
  const _Form(this.user);
  @override
  State<_Form> createState() => _FormPageState();
}

class _FormPageState extends State<_Form> {
  final key = GlobalKey<FormState>();
  late final name = TextEditingController(text: widget.user.name);
  late final phone = TextEditingController(text: widget.user.phone);
  late final location = TextEditingController(text: widget.user.location);
  bool saving = false;

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    location.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!key.currentState!.validate()) return;
    setState(() => saving = true);
    String message = 'saved';
    try {
      await repo.updateUser(
        AppUser(
          name.text,
          phone.text,
          location.text,
          isOwner: widget.user.isOwner,
        ),
      );
    } catch (_) {
      message = 'error';
    }
    if (!mounted) return;
    setState(() => saving = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.tr(message))));
  }

  void logout() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr('logout')),
        content: Text(context.tr('logoutConfirm')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr('cancel')),
          ),
          TextButton(
            onPressed: () async {
              try {
                await apiLogout();
              } catch (e) {
                debugPrint('logout error: $e');
              }
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('loggedIn');
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: Text(context.tr('exit')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Form(
    key: key,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          AppField(context.tr('name'), controller: name, required: true),
          AppField(
            context.tr('phone'),
            controller: phone,
            required: true,
            keyboard: TextInputType.phone,
          ),
          AppField(context.tr('location'), controller: location),
          AppButton(context.tr('save'), onPressed: _save, loading: saving),
          const SizedBox(height: 16),
          ListTile(
            title: Text(context.tr('language')),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'ar', label: Text('عربي')),
                ButtonSegment(value: 'en', label: Text('EN')),
              ],
              selected: {appState.locale.languageCode},
              onSelectionChanged: (s) => appState.setLanguage(s.first),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: Text(context.tr('myOrders')),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MyOrdersScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.admin_panel_settings),
            title: Text('إدارة المكتبة'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => OwnerScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(context.tr('logout')),
            onTap: logout,
          ),
          if (widget.user.isOwner)
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: Text(context.tr('reports')),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportsScreen()),
              ),
            ),
        ],
      ),
    ),
  );
}
