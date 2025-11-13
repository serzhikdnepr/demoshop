import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:test_shop/app/di/injector.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_list_cubit.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_list_state.dart';
import 'package:test_shop/features/catalog/presentation/widgets/product_list_item.dart';

import '../../../../generated/l10n.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.simpleCurrency(
      locale: Localizations.localeOf(context).toString(),
      name: 'UAH',
      decimalDigits: 2,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).catalogTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            onPressed: () => context.push('/browser'),
            tooltip: S.of(context).openBrowser,
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => context.push('/cart'),
            tooltip: S.of(context).cartTitle,
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.push('/favorites'),
            tooltip: S.of(context).favoritesTitle,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
            tooltip: S.of(context).settingsTitle,
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) => sl<ProductListCubit>()..fetchProducts(),
        child: BlocBuilder<ProductListCubit, ProductListState>(
          builder: (context, state) {
            if (state is ProductListLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProductListLoaded) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: S.of(context).searchHint,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (query) {
                        context.read<ProductListCubit>().search(query);
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = state.filteredProducts[index];
                        return ProductListItem(product: product);
                      },
                    ),
                  ),
                ],
              );
            } else if (state is ProductListError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
