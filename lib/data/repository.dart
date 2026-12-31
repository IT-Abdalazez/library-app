import 'models.dart';

/// The only contract between the UI and the server.
abstract class LibraryRepository {
  Future<List<Category>> getCategories();
  Future<List<Book>> getBooks();
  Future<Set<String>> getFavoriteIds();
  Future<void> setFavorite(String bookId, bool value);
  Future<AppUser> getUser();
  Future<void> updateUser(AppUser user);
  Future<List<AppNotification>> getNotifications();
  Future<Report> getReport(); // owner only
}

class MockRepository implements LibraryRepository {
  AppUser _user = const AppUser(
    'سارة أحمد',
    '0999999999',
    'دمشق',
    isOwner: true,
  );
  final Set<String> _favs = {'1'};

  Future<T> _wait<T>(T v) =>
      Future.delayed(const Duration(milliseconds: 300), () => v);

  @override
  Future<List<Category>> getCategories() => _wait(const [
    Category('n', 'روايات', 'Novels'),
    Category('s', 'علوم', 'Science'),
    Category('h', 'تاريخ', 'History'),
  ]);
  @override
  Future<List<Book>> getBooks() => _wait(const [
    Book(
      '1',
      'ليطمئن قلبي',
      'أدهم شرقاوي',
      'n',
      4,
      5000,
      'سيرة ذاتية بأسلوب روائي.',
    ),
    Book(
      '2',
      'موسم الهجرة إلى الشمال',
      'الطيب صالح',
      'n',
      2,
      6000,
      'رواية عن الهوية والاغتراب.',
    ),
    Book(
      '3',
      'A Brief History of Time',
      'Stephen Hawking',
      's',
      3,
      8000,
      'An introduction to cosmology.',
    ),
    Book('4', 'المقدمة', 'ابن خلدون', 'h', 0, 9000, 'في التاريخ وعلم العمران.'),
  ]);
  @override
  Future<Set<String>> getFavoriteIds() => _wait({..._favs});
  @override
  Future<void> setFavorite(String id, bool value) async =>
      value ? _favs.add(id) : _favs.remove(id);
  @override
  Future<AppUser> getUser() => _wait(_user);
  @override
  Future<void> updateUser(AppUser user) async => _user = user;
  @override
  Future<List<AppNotification>> getNotifications() => _wait([
    AppNotification(
      'موعد الإرجاع',
      'بقي يومان لإرجاع كتاب الأيام',
      DateTime(2026, 12, 24),
    ),
    AppNotification(
      'طلب استعارة جديد',
      'وصل طلب جديد إلى المكتبة',
      DateTime(2026, 12, 23),
    ),
  ]);
  @override
  Future<Report> getReport() => _wait(const Report(4, 7, 2, 1));
}
