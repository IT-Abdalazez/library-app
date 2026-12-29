import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/l10n.dart';
import '../data/models.dart';
import '../widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeState();
}

class _HomeState extends State<HomeScreen> {
  String? category;
  String query = '';

  Future<(List<Category>, List<Book>)> _load() async =>
      (await repo.getCategories(), await repo.getBooks());

  @override
  Widget build(BuildContext context) => AsyncView<(List<Category>, List<Book>)>(
        load: _load,
        builder: (data) {
          final (categories, books) = data;
          final q = query.toLowerCase();
          final shown = books.where((b) =>
              (category == null || b.categoryId == category) &&
              (b.title.toLowerCase().contains(q) || b.author.toLowerCase().contains(q)));
          return ListView(padding: const EdgeInsets.all(16), children: [
            AppField(context.tr('search'),
                icon: Icons.search, onChanged: (v) => setState(() => query = v)),
            Wrap(spacing: 8, children: [
              ChoiceChip(
                  label: Text(context.tr('all')),
                  selected: category == null,
                  onSelected: (_) => setState(() => category = null)),
              for (final c in categories)
                ChoiceChip(
                    label: Text(context.isAr ? c.nameAr : c.nameEn),
                    selected: category == c.id,
                    onSelected: (_) => setState(() => category = c.id)),
            ]),
            const SizedBox(height: 8),
            if (shown.isEmpty) Center(child: Text(context.tr('empty'))),
            for (final b in shown) BookCard(b),
          ]);
        },
      );
}
