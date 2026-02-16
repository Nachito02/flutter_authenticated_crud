import 'package:teslo_shop/features/products/domain/entities/product.dart';

abstract class ProductsDatasource {

  Future<List<Product>> getProductByPage({int limit = 10, int offset = 0});

  Future<Product> getProductById(String id);

  Future<List<Product>> searchProductsByTerm(String term);

  Future<List<Product>> createUpdateProducts(Map<String, dynamic> productLike);


}