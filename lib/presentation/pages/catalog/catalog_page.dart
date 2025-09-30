import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:market/data/models/pruduct.dart';
import 'package:market/core/bloc/shop_bloc.dart';
import 'package:market/core/bloc/shop_event.dart';
import 'package:market/core/bloc/shop_state.dart';
import 'package:market/presentation/navigation/app_routes.dart';

class CatalogPage extends StatelessWidget {
  CatalogPage({super.key});

  final products = List.generate(
    15,
    (i) => Product(
      id: i,
      name: 'Product $i',
      description: 'Description $i',
      price: 10.0 + i,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ShopBloc()..add(LoadProducts(products)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Catalog')),
        body: BlocBuilder<ShopBloc, ShopState>(
          builder: (context, state) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () {
                      context.go(AppRoutes.productDetailPage, extra: product);
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
