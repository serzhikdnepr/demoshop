import 'package:equatable/equatable.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

abstract class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object> get props => [];
}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<ProductEntity> allFavorites;
  final List<ProductEntity> filteredFavorites;

  const FavoriteLoaded({required this.allFavorites, required this.filteredFavorites});

  FavoriteLoaded copyWith({
    List<ProductEntity>? allFavorites,
    List<ProductEntity>? filteredFavorites,
  }) {
    return FavoriteLoaded(
      allFavorites: allFavorites ?? this.allFavorites,
      filteredFavorites: filteredFavorites ?? this.filteredFavorites,
    );
  }

  @override
  List<Object> get props => [allFavorites, filteredFavorites];
}

class FavoriteError extends FavoriteState {
  final String message;

  const FavoriteError({required this.message});

  @override
  List<Object> get props => [message];
}
