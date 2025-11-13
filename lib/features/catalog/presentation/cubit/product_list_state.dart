import 'package:equatable/equatable.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

abstract class ProductListState extends Equatable {
  const ProductListState();

  @override
  List<Object> get props => [];
}

class ProductListInitial extends ProductListState {}

class ProductListLoading extends ProductListState {}

class ProductListLoaded extends ProductListState {
  final List<ProductEntity> allProducts;
  final List<ProductEntity> filteredProducts;

  const ProductListLoaded({
    required this.allProducts,
    required this.filteredProducts,
  });

  ProductListLoaded copyWith({
    List<ProductEntity>? allProducts,
    List<ProductEntity>? filteredProducts,
  }) {
    return ProductListLoaded(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
    );
  }

  @override
  List<Object> get props => [allProducts, filteredProducts];
}

class ProductListError extends ProductListState {
  final String message;

  const ProductListError({required this.message});

  @override
  List<Object> get props => [message];
}

