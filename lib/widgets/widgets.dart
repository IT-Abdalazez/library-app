import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../screens/details.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  const AppButton(this.label, {super.key, this.onPressed, this.loading = false});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: FilledButton(
          onPressed: loading ? null : onPressed,
          child: loading
              ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(label),
        ),
      );
}

class AppField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final IconData? icon;
  final bool required;
  final TextInputType? keyboard;
  const AppField(this.label,
      {super.key, this.controller, this.onChanged, this.icon, this.required = false, this.keyboard});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextFormField(
          controller: controller,
          onChanged: onChanged,
          keyboardType: keyboard,
          decoration: InputDecoration(labelText: label, prefixIcon: icon == null ? null : Icon(icon)),
          validator: (v) => required && (v ?? '').trim().isEmpty ? context.tr('required') : null,
        ),
      );
}

class FavoriteButton extends StatelessWidget {
  final String id;
  const FavoriteButton(this.id, {super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appState,
        builder: (_, __) => IconButton(
          onPressed: () => appState.toggleFavorite(id),
          icon: Icon(appState.favorites.contains(id) ? Icons.favorite : Icons.favorite_border,
              color: AppColors.accent),
        ),
      );
}

/// Book row with a colored "spine" per book.
class BookCard extends StatelessWidget {
  final Book book;
  const BookCard(this.book, {super.key});
  @override
  Widget build(BuildContext context) {
    final color = AppColors.spines[book.categoryId.hashCode % AppColors.spines.length];
    return Card(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => DetailsScreen(book))),
        child: Container(
          decoration: BoxDecoration(border: BorderDirectional(start: BorderSide(color: color, width: 10))),
          child: ListTile(
            title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(book.author),
            trailing: FavoriteButton(book.id),
          ),
        ),
      ),
    );
  }
}

/// Loading, error and retry states for any request.
class AsyncView<T> extends StatefulWidget {
  final Future<T> Function() load;
  final Widget Function(T data) builder;
  const AsyncView({super.key, required this.load, required this.builder});
  @override
  State<AsyncView<T>> createState() => _AsyncViewState<T>();
}

class _AsyncViewState<T> extends State<AsyncView<T>> {
  late Future<T> future = widget.load();
  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
        future: future,
        builder: (context, s) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (s.hasError) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(context.tr('error')),
                TextButton(
                    onPressed: () => setState(() {
                          future = widget.load();
                        }),
                    child: Text(context.tr('retry'))),
              ]),
            );
          }
          return widget.builder(s.data as T);
        },
      );
}
