import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

class ProductListItem extends StatelessWidget {
  final ProductEntity product;
  const ProductListItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.simpleCurrency(
      locale: Localizations.localeOf(context).toString(),
      name: 'UAH',
      decimalDigits: 2,
    );

    return ListTile(
      title: Text(product.title),
      subtitle: Text(product.description),
      trailing: Text(currency.format(product.price)),
      onTap: () => context.push('/product/${product.id}')
    );
  }
}

