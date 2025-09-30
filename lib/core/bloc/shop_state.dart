// shop_state.dart
import 'package:equatable/equatable.dart';
import 'package:market/data/models/pruduct.dart';

class ShopState extends Equatable {
  final List<Product> products;
  final List<Product> favorites;
  final Map<Product, int> basket;

  const ShopState({
    required this.products,
    required this.favorites,
    required this.basket,
  });

  factory ShopState.initial() {
    return const ShopState(
      products: [],
      favorites: [],
      basket: {},
    );
  }

  double get totalPrice => basket.entries.map((e) => e.key.price * e.value).fold(0.0, (sum, e) => sum + e);

  @override
  List<Object?> get props => [products, favorites, basket];
}
