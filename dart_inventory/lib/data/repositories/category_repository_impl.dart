import '../../domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final List<Map<String, dynamic>> _categories = [];

  @override
  void addCategory(Map<String, dynamic> category) {
    _categories.add(category);
  }

  @override
  List<Map<String, dynamic>> getAllCategories() {
    return _categories;
  }
}
