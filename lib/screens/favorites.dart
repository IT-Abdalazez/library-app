import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/l10n.dart';
import '../data/models.dart';
import '../widgets/widgets.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) => AsyncView<List<Book>>(
        load: repo.getBooks,
        builder: (books) => ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            final list = books.where((b) => appState.favorites.contains(b.id)).toList();
            if (list.isEmpty) return Center(child: Text(context.tr('empty')));
            return ListView(
                padding: const EdgeInsets.all(16),
                children: [for (final b in list) BookCard(b)]);
          },
        ),
      );
}
