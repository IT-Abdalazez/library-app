import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/l10n.dart';
import '../data/models.dart';
import '../widgets/widgets.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(context.tr('reports'))),
        body: AsyncView<Report>(
          load: repo.getReport,
          builder: (r) => ListView(padding: const EdgeInsets.all(16), children: [
            for (final (key, value) in [
              ('books', r.books),
              ('borrowed', r.borrowed),
              ('pending', r.pending),
              ('unpaid', r.unpaid),
            ])
              Card(
                child: ListTile(
                  title: Text(context.tr(key)),
                  trailing: Text('$value', style: Theme.of(context).textTheme.headlineSmall),
                ),
              ),
          ]),
        ),
      );
}
