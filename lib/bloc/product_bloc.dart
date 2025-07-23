import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/product_model.dart';

part 'product_event.dart';

part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc(List<ProductModel> initialProducts)
    : super(ProductState(products: initialProducts, cartCount: 0)) {
    on<AddProduct>((event, emit) {
      final updatedProducts = state.products.map((product) {
        if (product.name == event.product.name) {
          product.count++;
        }
        return product;
      }).toList();
      emit(
        state.copyWith(
          products: updatedProducts,
          cartCount: state.cartCount + 1,
        ),
      );
    });

    on<RemoveProduct>((event, emit) {
      final updatedProducts = state.products.map((product) {
        if (product.name == event.product.name && product.count > 0) {
          product.count--;
        }
        return product;
      }).toList();
      final newCartCount = event.product.count > 0
          ? state.cartCount - 1
          : state.cartCount;
      emit(
        state.copyWith(
          products: updatedProducts,
          cartCount: newCartCount < 0 ? 0 : newCartCount,
        ),
      );
    });
  }
}
