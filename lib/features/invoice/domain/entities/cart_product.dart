// class CartProduct extends Equatable {
//   final Product? product;
//   final String? unitPrice;
//   final int? qty;

//   const CartProduct({this.product, this.unitPrice, this.qty});
//   int? get totalUnitPrice => ((int.parse(unitPrice!)) * qty!);

//   @override
//   List<Object?> get props => [product, unitPrice, qty];
// }
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_product.freezed.dart';
part 'cart_product.g.dart';

@freezed
class CartProduct with _$CartProduct {
  factory CartProduct(
      {required final String productId,
      required final String productName,
      required final String categoryId,
      required final String categoryEnName,
      required final String categoryMMName,
      required final int unitPrice,
      required final int qty,
      required final int totalPrice}) = _CartProduct;

  factory CartProduct.fromJson(Map<String, dynamic> json) =>
      _$CartProductFromJson(json);
}
