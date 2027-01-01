import 'api_client.dart';
import 'models.dart';
import 'repository.dart';

// الكتب والتصنيفات من الخادم، والباقي لسا وهمي
class ApiRepository extends MockRepository {
  @override
  Future<List<Book>> getBooks() async {
    final data = await apiGet('/books') as List;
    return data.map((j) => Book.fromJson(j)).toList();
  }

  @override
  Future<List<Category>> getCategories() async {
    try {
      final data = await apiGet('/categories') as List;
      return data.map((j) => Category.fromJson(j)).toList();
    } on ApiException catch (e) {
      if (e.status == 404 || e.status == 405) return [];
      rethrow;
    }
  }
}