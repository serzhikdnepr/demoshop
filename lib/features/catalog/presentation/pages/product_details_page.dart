import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:test_shop/app/di/injector.dart';
import 'package:test_shop/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_details_cubit.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_details_state.dart';

import '../../../../generated/l10n.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;
  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.simpleCurrency(
      locale: Localizations.localeOf(context).toString(),
      name: 'UAH',
      decimalDigits: 2,
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<ProductDetailsCubit>()..fetchProductDetails(productId),
        ),
        BlocProvider(
          create: (context) => sl<CartCubit>(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).productDetailsTitle),
        ),
        body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) {
            if (state is ProductDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProductDetailsLoaded) {
              final product = state.product;
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currency.format(product.price),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(product.description),
                    const SizedBox(height: 12),
                    Text(
                      product.detailDescription,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Row(
                          children: [
                            IconButton(
                              tooltip: S.of(context).toFavorites,
                              onPressed: () {
                                context
                                    .read<ProductDetailsCubit>()
                                    .toggleFavorite(product);
                              },
                              icon: Icon(
                                state.isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: state.isFavorite
                                    ? Colors.red
                                    : Theme.of(context).iconTheme.color,
                              ),
                            ),
                            Text(S.of(context).toFavorites),
                          ],
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            context.read<CartCubit>().addProductToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(S.of(context).addedToCart)),
                            );
                          },
                          icon: const Icon(Icons.shopping_cart_outlined),
                          label: Text(S.of(context).toCart),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            } else if (state is ProductDetailsError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
