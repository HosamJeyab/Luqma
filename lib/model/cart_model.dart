import 'package:luqma/model/product_model.dart';

class CartModel {
  final ProductModel product;
  int quantity;
  final String note;

  CartModel({
    required this.product,
    required this.quantity,
    required this.note,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    product: ProductModel.fromMap(json['product']),
    quantity: json['quantity'],
    note: json['note'],
  );

  Map<String, dynamic> toJson() => {
    'product': product.toMap(),
    'quantity': quantity,
    'note': note,
  };
}
