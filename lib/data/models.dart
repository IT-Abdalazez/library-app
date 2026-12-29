// Adjust the JSON keys to match the server.
class Category {
  final String id, nameAr, nameEn;
  const Category(this.id, this.nameAr, this.nameEn);
  factory Category.fromJson(Map<String, dynamic> j) =>
      Category('${j['id']}', j['name_ar'], j['name_en']);
}

class Book {
  final String id, title, author, categoryId, description;
  final int quantity;
  final double price;
  const Book(this.id, this.title, this.author, this.categoryId, this.quantity,
      this.price, this.description);
  factory Book.fromJson(Map<String, dynamic> j) => Book(
      '${j['id']}', j['title'], j['author'], '${j['category_id']}',
      j['quantity'], (j['price'] as num).toDouble(), j['description'] ?? '');
}

class AppUser {
  final String name, phone, location;
  final bool isOwner;
  const AppUser(this.name, this.phone, this.location, {this.isOwner = false});
  factory AppUser.fromJson(Map<String, dynamic> j) => AppUser(
      j['name'], j['phone'], j['location'] ?? '',
      isOwner: j['role'] == 'owner');
}

class AppNotification {
  final String title, body;
  final DateTime date;
  const AppNotification(this.title, this.body, this.date);
  factory AppNotification.fromJson(Map<String, dynamic> j) => AppNotification(
      j['title'], j['body'], DateTime.parse(j['created_at']));
}

class Report {
  final int books, borrowed, pending, unpaid;
  const Report(this.books, this.borrowed, this.pending, this.unpaid);
  factory Report.fromJson(Map<String, dynamic> j) =>
      Report(j['books'], j['borrowed'], j['pending'], j['unpaid']);
}
