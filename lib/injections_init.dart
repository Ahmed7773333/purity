import 'package:get_it/get_it.dart';
import 'package:purity/blocs/exports_blocs.dart';
import 'package:purity/blocs/get_wheel_products_bloc/get_wheel_products_bloc.dart';
import 'package:purity/core/base_injections.dart';
import 'package:purity/data/get_contacts/data_sources/get_contacts_remote_data.dart';
import 'package:purity/data/get_contacts/repositories/get_contacts_reposiory_impl.dart';
import 'package:purity/data/get_data/data_sources/get_data_remote_data.dart';
import 'package:purity/data/get_data/repositories/get_data_reposiory_impl.dart';
import 'package:purity/data/get_orders/data_sources/get_orders_remote_data.dart';
import 'package:purity/data/get_orders/repositories/get_orders_reposiory_impl.dart';
import 'package:purity/data/replace_points/data_sources/replace_points_remote_data.dart';
import 'package:purity/data/replace_points/repositories/replace_points_reposiory_impl.dart';
import 'package:purity/data/signup/data_sources/signup_remote_data.dart';
import 'package:purity/data/add_exchange/data_sources/add_exchange_remote_data.dart';
import 'package:purity/data/add_exchange/repositories/add_exchange_reposiory_impl.dart';
import 'package:purity/data/add_order/data_sources/add_order_remote_data.dart';
import 'package:purity/data/add_order/repositories/add_order_reposiory_impl.dart';
import 'package:purity/data/add_to_cart/data_sources/add_package_to_cart_remote_data.dart';
import 'package:purity/data/add_to_cart/data_sources/add_product_to_cart_remote_data.dart';
import 'package:purity/data/add_to_cart/repositories/add_package_to_cart_reposiory_impl.dart';
import 'package:purity/data/add_to_cart/repositories/add_product_to_cart_reposiory_impl.dart';
import 'package:purity/data/check_phone/data_sources/check_phone_remote_data.dart';
import 'package:purity/data/check_phone/repositories/check_phone_reposiory_impl.dart';
import 'package:purity/data/get_banners/data_sources/get_banners_remote_data.dart';
import 'package:purity/data/get_banners/repositories/get_banners_reposiory_impl.dart';
import 'package:purity/data/get_cart_products/data_sources/get_cart_packages_remote_data.dart';
import 'package:purity/data/get_cart_products/data_sources/get_cart_products_remote_data.dart';
import 'package:purity/data/get_cart_products/repositories/get_cart_packages_reposiory_impl.dart';
import 'package:purity/data/get_cart_products/repositories/get_cart_products_reposiory_impl.dart';
import 'package:purity/data/get_exchanges/data_sources/get_exchanges_remote_data.dart';
import 'package:purity/data/get_exchanges/repositories/get_exchanges_reposiory_impl.dart';
import 'package:purity/data/get_packages/data_sources/get_packages_remote_data.dart';
import 'package:purity/data/get_packages/repositories/get_packages_reposiory_impl.dart';
import 'package:purity/data/get_products/data_sources/get_products_remote_data.dart';
import 'package:purity/data/get_products/repositories/get_products_reposiory_impl.dart';
import 'package:purity/data/login/data_sources/login_remote_data.dart';
import 'package:purity/data/login/repositories/login_reposiory_impl.dart';
import 'package:purity/data/reset_password/data_sources/reset_password_remote_data.dart';
import 'package:purity/data/reset_password/repositories/reset_password_reposiory_impl.dart';
import 'package:purity/data/search/data_sources/search_remote_data.dart';
import 'package:purity/data/search/repositories/search_reposiory_impl.dart';
import 'package:purity/data/signup/repositories/signup_reposiory_impl.dart';
import 'package:purity/data/verify_code/data_sources/verify_code_remote_data.dart';
import 'package:purity/data/verify_code/repositories/verify_code_reposiory_impl.dart';
import 'package:purity/domain/add_exchange/repositories/add_exchange_reposiory.dart';
import 'package:purity/domain/add_exchange/use_cases/add_exchange.dart';
import 'package:purity/domain/add_order/repositories/add_order_reposiory.dart';
import 'package:purity/domain/add_order/use_cases/add_order.dart';
import 'package:purity/domain/add_to_cart/repositories/add_to_cart_reposiory.dart';
import 'package:purity/domain/add_to_cart/repositories/add_to_package_reposiory.dart';
import 'package:purity/domain/add_to_cart/use_cases/add_package_to_cart.dart';
import 'package:purity/domain/add_to_cart/use_cases/add_product_to_cart.dart';
import 'package:purity/domain/check_phone/repositories/check_phone_reposiory.dart';
import 'package:purity/domain/check_phone/use_cases/check_phone.dart';
import 'package:purity/domain/get_banners/repositories/get_banners_reposiory.dart';
import 'package:purity/domain/get_banners/use_cases/get_banners.dart';
import 'package:purity/domain/get_cart_products/repositories/get_cart_packages_reposiory.dart';
import 'package:purity/domain/get_cart_products/repositories/get_cart_products_reposiory.dart';
import 'package:purity/domain/get_cart_products/use_cases/get_cart_packages.dart';
import 'package:purity/domain/get_cart_products/use_cases/get_cart_products.dart';
import 'package:purity/domain/get_contacts/repositories/get_contacts_reposiory.dart';
import 'package:purity/domain/get_contacts/use_cases/get_contacts.dart';
import 'package:purity/domain/get_data/repositories/get_data_reposiory.dart';
import 'package:purity/domain/get_data/use_cases/get_data.dart';
import 'package:purity/domain/get_exchanges/repositories/get_exchanges_reposiory.dart';
import 'package:purity/domain/get_exchanges/use_cases/get_exchanges.dart';
import 'package:purity/domain/get_packages/repositories/get_packages_reposiory.dart';
import 'package:purity/domain/get_packages/use_cases/get_packages.dart';
import 'package:purity/domain/get_orders/repositories/get_orders_reposiory.dart';
import 'package:purity/domain/get_orders/use_cases/get_orders.dart';
import 'package:purity/domain/get_orders/use_cases/get_order_details.dart';
import 'package:purity/domain/get_products/repositories/get_products_reposiory.dart';
import 'package:purity/domain/get_products/use_cases/get_products.dart';
import 'package:purity/domain/login/repositories/login_reposiory.dart';
import 'package:purity/domain/login/use_cases/user_login.dart';
import 'package:purity/domain/replace_points/repositories/replace_points_reposiory.dart';
import 'package:purity/domain/replace_points/use_cases/replace_points.dart';
import 'package:purity/domain/reset_password/repositories/reset_password_reposiory.dart';
import 'package:purity/domain/reset_password/use_cases/reset_password.dart';
import 'package:purity/domain/search/repositories/search_reposiory.dart';
import 'package:purity/domain/search/use_cases/search.dart';
import 'package:purity/domain/signup/repositories/signup_reposiory.dart';
import 'package:purity/domain/signup/use_cases/user_signup.dart';
import 'package:purity/domain/verify_code/repositories/verify_code_reposiory.dart';
import 'package:purity/domain/verify_code/use_cases/verify_code.dart';
import 'package:purity/data/get_categories/data_sources/get_categories_remote_data.dart';
import 'package:purity/data/get_categories/repositories/get_categories_repository_impl.dart';
import 'package:purity/domain/get_categories/repositories/get_categories_repository.dart';
import 'package:purity/domain/get_categories/use_cases/get_categories.dart';
import 'package:purity/data/get_info/data_sources/get_info_remote_data.dart';
import 'package:purity/data/get_info/repositories/get_info_repository_impl.dart';
import 'package:purity/domain/get_info/repositories/get_info_repository.dart';
import 'package:purity/domain/get_info/use_cases/get_info.dart';
import 'package:purity/domain/get_products/use_cases/get_category_products.dart';
import 'package:purity/blocs/zone/zone_bloc.dart';
import 'package:purity/data/zone/data_sources/zone_remote_data.dart';
import 'package:purity/data/zone/repositories/zone_repository.dart';
import 'package:purity/blocs/add_address_bloc/add_address_bloc.dart';
import 'package:purity/data/add_address/data_sources/add_address_remote_data.dart';
import 'package:purity/data/add_address/repositories/add_address_repository.dart';

final inj = GetIt.instance;

Future<void> injectionsInit() async {
  baseInjectionInit();
  // Presentation Injections
  // Bloc
  inj.registerFactory(() => SignupBloc(userSignupUseCase: inj()));
  inj.registerFactory(() => LoginBloc(userLoginUseCase: inj()));
  inj.registerFactory(() => VerifyCodeBloc(verifyCodeUseCase: inj()));
  inj.registerFactory(() => GetWheelProductsBloc(getProductsUseCase: inj()));

  inj.registerFactory(() => ForgetPasswordBloc(
        checkPhoneUseCase: inj(),
        verifyCodeUseCase: inj(),
        resetPasswordUseCase: inj(),
      ));
  inj.registerFactory(() => HomeBloc(
        getProductsUseCase: inj(),
        getBannersUseCase: inj(),
        getCategoriesUseCase: inj(),
      ));
  inj.registerFactory(() => SearchBloc(searchUseCase: inj()));
  inj.registerFactory(
    () => AddExchangeBloc(addExchangeUseCase: inj(), getPackagesUseCase: inj()),
  );
  inj.registerFactory(() => GetPackagesBloc(getPackagesUseCase: inj()));
  inj.registerFactory(() => GetCartProductsBloc(
        getAllCartProducts: inj(),
        getAllCartPackages: inj(),
        addProductToCart: inj(),
        addPackageToCart: inj(),
      ));
  inj.registerFactory(() => AddOrderBloc(orderUseCase: inj()));
  inj.registerFactory(() => GetExchangesBloc(getAllExchanges: inj()));
  inj.registerFactory(() => GetDataBloc(getDataUseCase: inj()));
  inj.registerFactory(() => GetOrdersBloc(getOrdersUseCase: inj()));
  inj.registerFactory(() => GetOrderDetailsBloc(getOrderDetailsUseCase: inj()));
  inj.registerFactory(() => GetContactsBloc(getContactsUseCase: inj()));
  inj.registerFactory(() => ReplacePointsBloc(replacePointsUseCase: inj()));
  inj.registerFactory(() => GetInfoBloc(getInfoUseCase: inj()));
  inj.registerFactory(
      () => GetCategoryProductsBloc(getCategoryProductsUseCase: inj()));
  inj.registerFactory(() => ZoneBloc(repository: inj()));
  inj.registerFactory(() => AddAddressBloc(repository: inj()));

  // Domain Injections
  // User Cases
  inj.registerLazySingleton(() => UserSignupUseCase(repository: inj()));
  inj.registerLazySingleton(() => UserLoginUseCase(repository: inj()));
  inj.registerLazySingleton(() => VerifyCodeUseCase(repository: inj()));
  inj.registerLazySingleton(() => CheckPhoneUseCase(repository: inj()));
  inj.registerLazySingleton(() => ResetPasswordUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetProductsUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetBannersUseCase(repository: inj()));
  inj.registerLazySingleton(() => SearchUseCase(repository: inj()));
  inj.registerLazySingleton(() => AddExchangeUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetPackagesUseCase(repository: inj()));
  inj.registerLazySingleton(() => AddProductToCartUseCase(repository: inj()));
  inj.registerLazySingleton(() => AddPackageToCartUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetCartProductsUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetCartPackagesUseCase(repository: inj()));
  inj.registerLazySingleton(() => AddOrderUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetExchangesUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetDataUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetOrdersUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetOrderDetailsUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetContactsUseCase(repository: inj()));
  inj.registerLazySingleton(() => ReplacePointsUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetCategoriesUseCase(repository: inj()));
  inj.registerLazySingleton(() => GetInfoUseCase(repository: inj()));
  inj.registerLazySingleton(
      () => GetCategoryProductsUseCase(repository: inj()));

  // Repository
  inj.registerLazySingleton<SignupRepository>(
      () => SignupRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<LoginRepository>(
      () => LoginRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<VerifyCodeRepository>(() =>
      VerifyCodeRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<CheckPhoneRepository>(() =>
      CheckPhoneRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<ResetPasswordRepository>(() =>
      ResetPasswordRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetProductsRepository>(() =>
      GetProductsRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetBannersRepository>(() =>
      GetBannersRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<SearchRepository>(
      () => SearchRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<AddExchangeRepository>(() =>
      AddExchangeRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetPackagesRepository>(() =>
      GetPackagesRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<AddProductToCartRepository>(() =>
      AddProductToCartRepositoryImpl(
          remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<AddPackageToCartRepository>(() =>
      AddPackageToCartRepositoryImpl(
          remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetCartProductsRepository>(() =>
      GetCartProductsRepositoryImpl(
          remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetCartPackagesRepository>(() =>
      GetCartPackagesRepositoryImpl(
          remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<AddOrderRepository>(() =>
      AddOrderRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetExchangesRepository>(() =>
      GetExchangesRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetDataRepository>(
      () => GetDataRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetOrdersRepository>(() =>
      GetOrdersRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetContactsRepository>(() =>
      GetContactsRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<ReplacePointsRepository>(() =>
      ReplacePointsRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetCategoriesRepository>(() =>
      GetCategoriesRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<GetInfoRepository>(
      () => GetInfoRepositoryImpl(remoteDataSource: inj(), networkInfo: inj()));
  inj.registerLazySingleton<ZoneRepository>(
      () => ZoneRepositoryImpl(remoteData: inj()));
  inj.registerLazySingleton<AddAddressRepository>(
      () => AddAddressRepositoryImpl(remoteData: inj()));

  // Data Injections
  // RemoteData
  inj.registerLazySingleton<SignupRemoteData>(
      () => SignupRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<LoginRemoteData>(
      () => LoginRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<VerifyCodeRemoteData>(
      () => VerifyCodeRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<CheckPhoneRemoteData>(
      () => CheckPhoneRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<ResetPasswordRemoteData>(
      () => ResetPasswordRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetProductsRemoteData>(
      () => GetProductsRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetBannersRemoteData>(
      () => GetBannersRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<SearchRemoteData>(
      () => SearchRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<AddExchangeRemoteData>(
      () => AddExchangeRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetPackagesRemoteData>(
      () => GetPackagesRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<AddProductToCartRemoteData>(
      () => AddProductToCartRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<AddPackageToCartRemoteData>(
      () => AddPackageToCartRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetCartProductsRemoteData>(
      () => GetCartProductsRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetCartPackagesRemoteData>(
      () => GetCartPackagesRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<AddOrderRemoteData>(
      () => AddOrderRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetExchangesRemoteData>(
      () => GetExchangesRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetDataRemoteData>(
      () => GetDataRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetOrdersRemoteData>(
      () => GetOrdersRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetContactsRemoteData>(
      () => GetContactsRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<ReplacePointsRemoteData>(
      () => ReplacePointsRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetCategoriesRemoteData>(
      () => GetCategoriesRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<GetInfoRemoteData>(
      () => GetInfoRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<ZoneRemoteData>(
      () => ZoneRemoteDataImpl(client: inj()));
  inj.registerLazySingleton<AddAddressRemoteData>(
      () => AddAddressRemoteDataImpl(client: inj()));
}
