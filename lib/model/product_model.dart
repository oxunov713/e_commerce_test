import 'package:intl/intl.dart';

class ProductModel {
  final String name;
  final String image;
  final int price;
  final int discount;
  final String description;
  int count;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.discount,
    required this.description,
    this.count = 0,
  });

  String get formattedPrice =>
      "${NumberFormat('#,###', 'uz_UZ').format(price)} so'm";

  int get discountedPrice => (price * (100 - discount) ~/ 100);

  String get formattedDiscountedPrice =>
      "${NumberFormat('#,###', 'uz_UZ').format(discountedPrice)} so'm";
}
