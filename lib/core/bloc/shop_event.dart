import 'package:equatable/equatable.dart';
import 'package:market/data/models/pruduct.dart';

abstract class ShopEvent extends Equatable {
  const ShopEvent();
  @override
  List<Object?> get props => [];
}

class LoadProducts extends ShopEvent {
  final List<Product> products;
  const LoadProducts(this.products);
}

class ToggleFavorite extends ShopEvent {
  final Product product;
  const ToggleFavorite(this.product);
}

class AddToBasket extends ShopEvent {
  final Product product;
  const AddToBasket(this.product);
}

class RemoveFromBasket extends ShopEvent {
  final Product product;
  const RemoveFromBasket(this.product);
}

class ClearBasket extends ShopEvent {}
