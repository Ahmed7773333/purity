import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/core/entities_models/category/category.dart';
import 'package:purity/core/entities_models/product/product.dart';
import 'package:purity/core/helper/classes/errors/failures.dart';
import 'package:purity/core/helper/functions/failure_to_message.dart';
import 'package:purity/domain/get_banners/use_cases/get_banners.dart';
import 'package:purity/domain/get_products/use_cases/get_products.dart';
import 'package:purity/domain/get_categories/use_cases/get_categories.dart';

import '../../core/entities_models/banner/banner_slider.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetProductsUseCase getProductsUseCase;
  final GetBannersUseCase getBannersUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;
  HomeBloc({
    required this.getProductsUseCase,
    required this.getBannersUseCase,
    required this.getCategoriesUseCase,
  }) : super(HomeInitial()) {
    on<HomeEvent>((event, emit) async {
      if (event is GetEvent) {
        emit(LoadingState());
        final getProducts = await getProductsUseCase();
        await getProducts.fold(
          (failure) async {
            if (failure is ErrorFailure) {
              emit(ErrorProductsState(message: failure.message));
            } else {
              emit(ErrorProductsState(message: failureToMessage(failure)));
            }
          },
          (productsCategories) async {
            final getBanners = await getBannersUseCase();
            await getBanners.fold(
              (failure) async {
                if (failure is ErrorFailure) {
                  emit(ErrorBannersState(message: failure.message));
                } else {
                  emit(ErrorBannersState(message: failureToMessage(failure)));
                }
              },
              (banners) async {
                final getCategories = await getCategoriesUseCase();
                await getCategories.fold((failure) async {
                  // For now, if categories fail, we use what we have or empty or emit error?
                  // Assuming we just log or proceed with empty if separate endpoint fails,
                  // OR we can emit minimal state.
                  // But strictly, we should probably fail the whole Load if vital.
                  // Let's assume we proceed but with empty categories or error.
                  // The user flow suggests this is replacing static data.
                  emit(ErrorProductsState(message: failureToMessage(failure)));
                }, (categories) async {
                  final getFeatureProducts =
                      await getProductsUseCase.getFeatureProducts();
                  await getFeatureProducts.fold((failure) async {
                    emit(
                        ErrorProductsState(message: failureToMessage(failure)));
                  }, (featureProducts) async {
                    emit(LoadedState(
                      products: productsCategories.products,
                      categories: categories, // Use fetched categories
                      banners: banners,
                      featureProducts: featureProducts,
                      selectedCategory: 0,
                    ));
                  });
                });
              },
            );
          },
        );
      } else if (event is SelectCategoryEvent) {
        emit(LoadingState());
        emit(event.state.copyWith(event.selectedCategory));
      }
    });
  }
}
