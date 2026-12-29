import 'package:flutter/material.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../widgets/widgets.dart';
import 'orders/order_request_screen.dart';

class DetailsScreen extends StatelessWidget {
  final Book book;
  const DetailsScreen(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(actions: [FavoriteButton(book.id)]),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Icon(Icons.menu_book, size: 120, color: AppColors.primary),
        Text(book.title, style: t.headlineMedium),
        Text(book.author, style: t.titleMedium),
        ListTile(title: Text(context.tr('price')), trailing: Text(book.price.toStringAsFixed(0))),
        ListTile(title: Text(context.tr('available')), trailing: Text('${book.quantity}')),
        Text(context.tr('description'), style: t.titleLarge),
        const SizedBox(height: 8),
        Text(book.description),
      ]),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: AppButton(context.tr('borrow'),
            onPressed: book.quantity == 0
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            OrderRequestScreen(bookTitle: book.title)))),
      ),
    );
  }
}
