import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/bloc/shop_bloc.dart';
import 'package:market/core/bloc/shop_event.dart';
import 'package:market/core/bloc/shop_state.dart';

class BasketPage extends StatelessWidget {
  const BasketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Basket')),
      body: BlocBuilder<ShopBloc, ShopState>(
        builder: (context, state) {
          if (state.basket.isEmpty) return const Center(child: Text('The basket is empty'));

          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: state.basket.entries.map((entry) {
                    final product = entry.key;
                    final quantity = entry.value;
                    return ListTile(
                      title: Text(product.name),
                      subtitle: Text('Qty: $quantity - \$${(product.price * quantity).toStringAsFixed(2)}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => context.read<ShopBloc>().add(RemoveFromBasket(product)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => context.read<ShopBloc>().add(AddToBasket(product)),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Total: \$${state.totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 20)),
              ),
              ElevatedButton(
                onPressed: () => context.read<ShopBloc>().add(ClearBasket()),
                child: const Text('Clear basket'),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }
}
