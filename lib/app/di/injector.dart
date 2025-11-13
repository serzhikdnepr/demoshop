import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_shop/features/cart/data/datasources/cart_local_datasource.dart';
import 'package:test_shop/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';
import 'package:test_shop/features/cart/domain/usecases/add_to_cart.dart';
import 'package:test_shop/features/cart/domain/usecases/clear_cart.dart';
import 'package:test_shop/features/cart/domain/usecases/get_cart_items.dart';
import 'package:test_shop/features/cart/domain/usecases/remove_from_cart.dart';
import 'package:test_shop/features/cart/domain/usecases/update_cart_quantity.dart';
import 'package:test_shop/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:test_shop/features/catalog/data/datasources/product_remote_datasource.dart';
import 'package:test_shop/features/catalog/data/repositories/product_repository_impl.dart';
import 'package:test_shop/features/catalog/domain/repositories/product_repository.dart';
import 'package:test_shop/features/catalog/domain/usecases/get_product_details.dart';
import 'package:test_shop/features/catalog/domain/usecases/get_products.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_details_cubit.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_list_cubit.dart';
import 'package:test_shop/features/favorites/data/datasources/favorite_local_datasource.dart';
import 'package:test_shop/features/favorites/data/repositories/favorite_repository_impl.dart';
import 'package:test_shop/features/favorites/domain/repositories/favorite_repository.dart';
import 'package:test_shop/features/favorites/domain/usecases/add_favorite.dart';
import 'package:test_shop/features/favorites/domain/usecases/get_favorites.dart';
import 'package:test_shop/features/favorites/domain/usecases/is_favorite.dart';
import 'package:test_shop/features/favorites/domain/usecases/remove_favorite.dart';
import 'package:test_shop/features/favorites/presentation/cubit/favorite_cubit.dart';
import 'package:test_shop/features/settings/data/datasources/theme_local_datasource.dart';
import 'package:test_shop/features/settings/data/repositories/theme_repository_impl.dart';
import 'package:test_shop/features/settings/domain/repositories/theme_repository.dart';
import 'package:test_shop/features/settings/domain/usecases/get_theme.dart';
import 'package:test_shop/features/settings/domain/usecases/set_theme.dart';
import 'package:test_shop/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:test_shop/features/web_browser/presentation/cubit/web_browser_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features
  // Catalog
  sl.registerFactory(() => ProductListCubit(getProducts: sl()));
  sl.registerFactory(() => ProductDetailsCubit(
        getProductDetails: sl(),
        isFavorite: sl(),
        favoriteCubit: sl(),
      ));
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetProductDetails(sl()));
  sl.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(dio: sl()));

  // Web Browser
  sl.registerFactory(() => WebBrowserCubit());

  // Cart
  sl.registerFactory(() => CartCubit(
        getCartItems: sl(),
        addToCart: sl(),
        updateCartQuantity: sl(),
        removeFromCart: sl(),
        clearCart: sl(),
      ));
  sl.registerLazySingleton(() => GetCartItems(sl()));
  sl.registerLazySingleton(() => AddToCart(sl()));
  sl.registerLazySingleton(() => UpdateCartQuantity(sl()));
  sl.registerLazySingleton(() => RemoveFromCart(sl()));
  sl.registerLazySingleton(() => ClearCart(sl()));
  sl.registerLazySingleton<CartRepository>(
      () => CartRepositoryImpl(localDataSource: sl()));
  sl.registerLazySingleton<CartLocalDataSource>(
      () => CartLocalDataSourceImpl(sharedPreferences: sl()));

  // Favorites
  sl.registerLazySingleton(() => FavoriteCubit(
        getFavorites: sl(),
        addFavorite: sl(),
        removeFavorite: sl(),
        isFavorite: sl(),
      ));
  sl.registerLazySingleton(() => GetFavorites(sl()));
  sl.registerLazySingleton(() => AddFavorite(sl()));
  sl.registerLazySingleton(() => RemoveFavorite(sl()));
  sl.registerLazySingleton(() => IsFavorite(sl()));
  sl.registerLazySingleton<FavoriteRepository>(
      () => FavoriteRepositoryImpl(localDataSource: sl()));
  sl.registerLazySingleton<FavoriteLocalDataSource>(
      () => FavoriteLocalDataSourceImpl(sharedPreferences: sl()));

  // Settings
  sl.registerFactory(() => ThemeCubit(getTheme: sl(), setTheme: sl()));
  sl.registerLazySingleton(() => GetTheme(sl()));
  sl.registerLazySingleton(() => SetTheme(sl()));
  sl.registerLazySingleton<ThemeRepository>(
      () => ThemeRepositoryImpl(localDataSource: sl()));
  sl.registerLazySingleton<ThemeLocalDataSource>(
      () => ThemeLocalDataSourceImpl(sharedPreferences: sl()));

  // Core

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
}
