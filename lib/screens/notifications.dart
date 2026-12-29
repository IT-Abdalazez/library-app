import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/l10n.dart';
import '../data/models.dart';
import '../widgets/widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) => AsyncView<List<AppNotification>>(
        load: repo.getNotifications,
        builder: (list) => list.isEmpty
            ? Center(child: Text(context.tr('empty')))
            : ListView(children: [
                for (final n in list)
                  ListTile(
                    leading: const Icon(Icons.notifications),
                    title: Text(n.title),
                    subtitle: Text(n.body),
                    trailing: Text('${n.date.day}/${n.date.month}'),
                  ),
              ]),
      );
}
