import 'package:flutter/material.dart';
import '../data/repository.dart';
import '../data/api_repository.dart';

/// Swap MockRepository with your API implementation here.
final LibraryRepository repo = ApiRepository();
final appState = AppState();

class AppState extends ChangeNotifier {
  Locale locale = const Locale('ar');
  final Set<String> favorites = {};

  void setLanguage(String code) {
    locale = Locale(code);
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final ids = await repo.getFavoriteIds();
    favorites
      ..clear()
      ..addAll(ids);
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    final value = !favorites.contains(id);
    value ? favorites.add(id) : favorites.remove(id);
    notifyListeners();
    try {
      await repo.setFavorite(id, value);
    } catch (_) {
      value ? favorites.remove(id) : favorites.add(id); // rollback
      notifyListeners();
    }
  }
}
