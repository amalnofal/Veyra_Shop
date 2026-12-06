import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../../features/addresses/data/datasources/address_remote_data_source.dart';
import '../../features/addresses/data/repositories/address_repository_impl.dart';
import '../../features/addresses/domain/repositories/address_repository.dart';
import '../../features/addresses/presentation/cubit/addresses_cubit.dart';
import '../../features/admin/data/datasources/admin_remote_data_source.dart';
import '../../features/admin/data/repositories/admin_repository_impl.dart';
import '../../features/admin/domain/repositories/admin_repository.dart';
import '../../features/admin/presentation/cubit/admin_cubit.dart';
import '../../features/admin/presentation/cubit/admin_product_form_cubit.dart';
import '../../features/admin/presentation/cubit/admin_products_cubit.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/cart/data/datasources/cart_remote_data_source.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/cart/presentation/cubit/cart_cubit.dart';
import '../../features/favorites/data/datasources/favorites_remote_data_source.dart';
import '../../features/favorites/data/repositories/favorites_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorites_repository.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../features/orders/data/datasources/order_remote_data_source.dart';
import '../../features/orders/data/repositories/order_repository_impl.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/products/data/datasources/custom_product_remote_data_source.dart';
import '../../features/products/data/datasources/product_remote_data_source.dart';
import '../../features/profile/data/datasources/profile_remote_data_source.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/presentation/cubit/change_password_cubit.dart';
import '../../features/profile/presentation/cubit/edit_name_cubit.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/presentation/cubit/search_cubit.dart';
import '../constants/api_constants.dart';

final sl = GetIt.instance;

Future<void> setupDependencies() async {
  sl
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 20),
          headers: const {'Accept': 'application/json'},
        ),
      ),
    )
    ..registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSource(sl<Dio>()),
    )
    ..registerLazySingleton<CustomProductRemoteDataSource>(
      () => CustomProductRemoteDataSource(sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(
        sl<ProductRemoteDataSource>(),
        sl<CustomProductRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<SearchCubit>(
      () => SearchCubit(sl<ProductRepository>()),
    )
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSource(sl<FirebaseAuth>(), sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
    )
    ..registerLazySingleton<AuthCubit>(() => AuthCubit(sl<AuthRepository>()))
    ..registerLazySingleton<FavoritesRemoteDataSource>(
      () => FavoritesRemoteDataSource(sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<FavoritesRepository>(
      () => FavoritesRepositoryImpl(sl<FavoritesRemoteDataSource>()),
    )
    ..registerLazySingleton<FavoritesCubit>(
      () => FavoritesCubit(sl<FavoritesRepository>(), sl<AuthCubit>()),
    )
    ..registerLazySingleton<CartRemoteDataSource>(
      () => CartRemoteDataSource(sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<CartRepository>(
      () => CartRepositoryImpl(sl<CartRemoteDataSource>()),
    )
    ..registerLazySingleton<CartCubit>(
      () => CartCubit(sl<CartRepository>(), sl<AuthCubit>()),
    )
    ..registerLazySingleton<AddressRemoteDataSource>(
      () => AddressRemoteDataSource(sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<AddressRepository>(
      () => AddressRepositoryImpl(sl<AddressRemoteDataSource>()),
    )
    ..registerLazySingleton<AddressesCubit>(
      () => AddressesCubit(sl<AddressRepository>(), sl<AuthCubit>()),
    )
    ..registerLazySingleton<OrderRemoteDataSource>(
      () => OrderRemoteDataSource(sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<OrderRepository>(
      () => OrderRepositoryImpl(sl<OrderRemoteDataSource>()),
    )
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSource(sl<FirebaseAuth>(), sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
    )
    ..registerLazySingleton<AdminRemoteDataSource>(
      () => AdminRemoteDataSource(sl<FirebaseFirestore>()),
    )
    ..registerLazySingleton<AdminRepository>(
      () => AdminRepositoryImpl(sl<AdminRemoteDataSource>()),
    )
    ..registerLazySingleton<AdminCubit>(
      () => AdminCubit(sl<AdminRepository>(), sl<AuthCubit>()),
    )
    // A fresh cubit for every sheet or screen that needs one.
    ..registerFactory<EditNameCubit>(
      () => EditNameCubit(sl<ProfileRepository>()),
    )
    ..registerFactory<ChangePasswordCubit>(
      () => ChangePasswordCubit(sl<ProfileRepository>()),
    )
    ..registerFactory<AdminProductsCubit>(
      () => AdminProductsCubit(sl<ProductRepository>()),
    )
    ..registerFactory<AdminProductFormCubit>(
      () => AdminProductFormCubit(sl<ProductRepository>()),
    );
}
