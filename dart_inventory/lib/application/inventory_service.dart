import '../domain/entities/product.dart';
import '../domain/repositories/category_repository.dart';
import '../domain/repositories/product_repository.dart';

class InventoryService {
  final CategoryRepository _categoryRepository;
  final ProductRepository _productRepository;

  InventoryService(this._categoryRepository, this._productRepository);

  void addCategory(int id, String name) {
    _categoryRepository.addCategory({'id': id, 'name': name});
  }

  List<Map<String, dynamic>> getCategories() {
    return _categoryRepository.getAllCategories();
  }

  void addProduct(int id, String name, int categoryId) {
    _productRepository.addProduct(Product(id: id, name: name, categoryId: categoryId));
  }

  List<Product> getProductsByCategory(int categoryId) {
    return _productRepository.getProductsByCategoryId(categoryId);
  }
}
