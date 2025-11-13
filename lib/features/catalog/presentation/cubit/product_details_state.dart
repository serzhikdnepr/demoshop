import 'package:equatable/equatable.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

abstract class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsLoaded extends ProductDetailsState {
  final ProductEntity product;
  final bool isFavorite;

  const ProductDetailsLoaded({required this.product, this.isFavorite = false});

  @override
  List<Object> get props => [product, isFavorite];
}

class ProductDetailsError extends ProductDetailsState {
  final String message;

  const ProductDetailsError({required this.message});

  @override
  List<Object> get props => [message];
}

