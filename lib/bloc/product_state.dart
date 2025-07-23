part of 'product_bloc.dart';

class ProductState {
  final List<ProductModel> products;
  final int cartCount;

  ProductState({required this.products, required this.cartCount});

  ProductState copyWith({List<ProductModel>? products, int? cartCount}) {
    return ProductState(
      products: products ?? this.products,
      cartCount: cartCount ?? this.cartCount,
    );
  }
}
