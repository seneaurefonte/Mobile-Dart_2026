import '../entities/product.dart';

abstract class ProductRepository {
  void addProduct(Product product);
  List<Product> getProductsByCategoryId(int categoryId);
}
