import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final List<Product> _products = [];

  @override
  void addProduct(Product product) {
    _products.add(product);
  }

  @override
  List<Product> getProductsByCategoryId(int categoryId) {
    return _products.where((product) => product.categoryId == categoryId).toList();
  }
}
