import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/bloc/shop_bloc.dart';
import 'package:market/core/bloc/shop_event.dart';
import 'package:market/core/bloc/shop_state.dart';
import 'package:market/presentation/pages/catalog/product_detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: BlocBuilder<ShopBloc, ShopState>(
        builder: (context, state) {
          if (state.favorites.isEmpty) return const Center(child: Text('The favorites is empty'));

          return ListView.builder(
            itemCount: state.favorites.length,
            itemBuilder: (context, index) {
              final product = state.favorites[index];
              return ListTile(
                title: Text(product.name),
                subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => context.read<ShopBloc>().add(ToggleFavorite(product)),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
