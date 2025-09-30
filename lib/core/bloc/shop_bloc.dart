import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/data/models/pruduct.dart';
import 'shop_event.dart';
import 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  ShopBloc() : super(ShopState.initial()) {
    on<LoadProducts>((event, emit) {
      emit(ShopState(
        products: event.products,
        favorites: state.favorites,
        basket: state.basket,
      ));
    });

    on<ToggleFavorite>((event, emit) {
      final favorites = List<Product>.from(state.favorites);
      if (favorites.contains(event.product)) {
        favorites.remove(event.product);
      } else {
        favorites.add(event.product);
      }
      emit(ShopState(
        products: state.products,
        favorites: favorites,
        basket: state.basket,
      ));
    });

    on<AddToBasket>((event, emit) {
      final basket = Map<Product, int>.from(state.basket);
      basket[event.product] = (basket[event.product] ?? 0) + 1;
      emit(ShopState(
        products: state.products,
        favorites: state.favorites,
        basket: basket,
      ));
    });

    on<RemoveFromBasket>((event, emit) {
      final basket = Map<Product, int>.from(state.basket);
      if (basket.containsKey(event.product)) {
        if (basket[event.product]! > 1) {
          basket[event.product] = basket[event.product]! - 1;
        } else {
          basket.remove(event.product);
        }
        emit(ShopState(
          products: state.products,
          favorites: state.favorites,
          basket: basket,
        ));
      }
    });

    on<ClearBasket>((event, emit) {
      emit(ShopState(
        products: state.products,
        favorites: state.favorites,
        basket: {},
      ));
    });
  }
}
