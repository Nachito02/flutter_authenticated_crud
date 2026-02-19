import 'package:flutter_riverpod/legacy.dart';
import 'package:teslo_shop/features/products/domain/domain.dart';
import 'package:teslo_shop/features/products/presentation/providers/products_repository_provider.dart';

final productProvider = StateNotifierProvider.autoDispose
    .family<ProductNotifier, ProductState, String>((ref, productId) {
  final productRepository = ref.watch(productRepositoryProvider);

  return ProductNotifier(
      productRepository: productRepository, productId: productId);
});

class ProductNotifier extends StateNotifier<ProductState> {
  final ProductRepository productRepository;
  final String productId;

  ProductNotifier({required this.productRepository, required this.productId})
      : super(ProductState(id: productId)) {
    loadProduct();
  }

  Future<void> loadProduct() async {
    try {
      if (state.id == 'new') {
       state = state.copyWith(isLoading: false, product: _newEmptyProduct());
      }

      final product = await productRepository.getProductById(state.id);
      state = state.copyWith(product: product, isLoading: false);
    } catch (e) {
      // throw Exception();
    }
  }

  Product _newEmptyProduct() {
    return Product(
        id: 'new',
        title: '',
        images: [],
        stock: 0,
        price: 0,
        sizes: [],
        tags: [],
        slug: '',
        description: '',
        gender: 'men');
  }
}

class ProductState {
  final String id;
  final Product? product;
  final bool isLoading;
  final bool isSaving;

  ProductState(
      {required this.id,
      this.product,
      this.isLoading = true,
      this.isSaving = false});

  ProductState copyWith(
          {String? id, Product? product, bool? isLoading, bool? isSaving}) =>
      ProductState(
          id: id ?? this.id,
          product: product ?? this.product,
          isLoading: isLoading ?? this.isLoading,
          isSaving: isSaving ?? this.isSaving);
}
