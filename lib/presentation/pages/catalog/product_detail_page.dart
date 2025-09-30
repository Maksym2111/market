import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/data/models/pruduct.dart';
import 'package:market/core/bloc/shop_bloc.dart';
import 'package:market/core/bloc/shop_event.dart';
import 'package:market/core/bloc/shop_state.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<ShopBloc, ShopState>(
          builder: (context, state) {
            final isFavorite = state.favorites.contains(product);
            final quantity = state.basket[product] ?? 0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.description),
                const SizedBox(height: 16),
                Text('\$${product.price.toStringAsFixed(2)}'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ElevatedButton.icon(
                      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                      label: const Text('Favorite'),
                      onPressed: () => context.read<ShopBloc>().add(ToggleFavorite(product)),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Add to Basket'),
                      onPressed: () => context.read<ShopBloc>().add(AddToBasket(product)),
                    ),
                    if (quantity > 0) Text('In Basket: $quantity'),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
