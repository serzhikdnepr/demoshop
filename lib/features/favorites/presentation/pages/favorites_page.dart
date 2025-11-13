import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_shop/features/favorites/presentation/cubit/favorite_cubit.dart';
import 'package:test_shop/features/favorites/presentation/cubit/favorite_state.dart';

import '../../../../generated/l10n.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    // Безопасно дергаем обновление после построения, используя глобальный FavoriteCubit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<FavoriteCubit>().loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).favoritesTitle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: S.of(context).searchFavoritesHint,
                border: const OutlineInputBorder(),
              ),
              onChanged: (q) => context.read<FavoriteCubit>().search(q),
            ),
          ),
          Expanded(
            child: BlocBuilder<FavoriteCubit, FavoriteState>(
              builder: (context, state) {
                if (state is FavoriteLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is FavoriteLoaded) {
                  if (state.filteredFavorites.isEmpty) {
                    return Center(child: Text(S.of(context).favoritesEmpty));
                  }
                  return ListView.builder(
                    itemCount: state.filteredFavorites.length,
                    itemBuilder: (context, index) {
                      final product = state.filteredFavorites[index];
                      return ListTile(
                        title: Text(product.title),
                        subtitle: Text(product.description),
                        onTap: () => context.push('/product/${product.id}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            context.read<FavoriteCubit>().toggleFavorite(product);
                          },
                        ),
                      );
                    },
                  );
                } else if (state is FavoriteError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
