import 'package:flutter_riverpod/legacy.dart';
import 'package:teslo_shop/features/products/domain/entities/product.dart';
import 'package:teslo_shop/features/products/domain/repositories/product_repository.dart';
import 'package:teslo_shop/features/products/presentation/providers/products_repository_provider.dart';

//provider

final productsProvider =
    StateNotifierProvider<ProductsNotifier, ProductsState>((ref) {
  final productsRepository = ref.watch(productRepositoryProvider);

  return ProductsNotifier(productRepository: productsRepository);
});

//NOTIFIER
class ProductsNotifier extends StateNotifier<ProductsState> {
  ProductsNotifier({required this.productRepository}) : super(ProductsState()) {
    loadNextPage();
  }

  final ProductRepository productRepository;

  Future loadNextPage() async {
    if (state.isLastPage || state.isLastPage) return;

    final products = await productRepository.getProductByPage(
        limit: state.limit, offset: state.offset);

    if (products.isEmpty) {
      state = state.copyWith(isLoading: false, isLastPage: true);
      return;
    }

    state = state.copyWith(
        isLastPage: false,
        isLoading: false,
        offset: state.offset + 10,
        products: [...state.products, ...products]);
  }
}

//STATE //
class ProductsState {
  final bool isLastPage;
  final int limit;
  final int offset;
  final bool isLoading;

  final List<Product> products;

  ProductsState(
      {this.isLastPage = false,
      this.limit = 10,
      this.offset = 0,
      this.isLoading = false,
      this.products = const []});

  ProductsState copyWith({
    bool? isLastPage,
    int? limit,
    int? offset,
    bool? isLoading,
    List<Product>? products,
  }) =>
      ProductsState(
          isLastPage: isLastPage ?? this.isLastPage,
          limit: limit ?? this.limit,
          offset: offset ?? this.offset,
          isLoading: isLoading ?? this.isLoading,
          products: products ?? this.products);
}
