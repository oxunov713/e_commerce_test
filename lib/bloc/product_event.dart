part of 'product_bloc.dart';

abstract class ProductEvent {}

class AddProduct extends ProductEvent {
  final ProductModel product;

  AddProduct(this.product);
}

class RemoveProduct extends ProductEvent {
  final ProductModel product;

  RemoveProduct(this.product);
}
