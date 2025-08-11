import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../dataProvider/model/category_model.dart';
import '../../dataProvider/model/product_response.dart';
import '../../dataProvider/network/exceptions.dart';
import '../../helper/enum/search_type.dart';
import '../../repository/data_manager.dart';
import '../api_request_status.dart';

part 'home_bloc.freezed.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DataManager _dataManager;

  HomeBloc(this._dataManager) : super(const HomeState()) {
    on<_FetchProducts>(_onFetchProducts);
    on<_FetchCategoriesEvent>(_onFetchCategories);
    on<_FetchProductsByCategory>(_onFetchProductsByCategory);
    on<_FetchProductDetails>(_onFetchProductDetails);
    on<_ToggleFavoriteProduct>(_onToggleFavoriteProduct);
    on<_OnSearch>(_onSearch);
    on<_ClearSearch>(_onClearSearch);
  }

  Future<void> _onFetchProducts(
    _FetchProducts event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(productsARS: ApiRequestStatusLoading()));

    try {
      final response = await _dataManager.getProducts(
        limit: event.limit,
        skip: event.skip,
      );

      emit(
        state.copyWith(
          productsARS: ApiRequestStatusSuccess(),
          product: response,
        ),
      );
    } on ApiException catch (e) {
      emit(
        state.copyWith(
          productsARS: ApiRequestStatusFailure(e.statusCode, e.message),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          productsARS: ApiRequestStatusFailure(null, e.toString()),
        ),
      );
    }
  }

  Future<void> _onFetchCategories(
    _FetchCategoriesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(categoriesARS: ApiRequestStatusLoading()));

    try {
      final categories = await _dataManager.getCategories();
      emit(
        state.copyWith(
          categoriesARS: ApiRequestStatusSuccess(),
          categories: categories,
        ),
      );
    } on ApiException catch (e) {
      emit(
        state.copyWith(
          categoriesARS: ApiRequestStatusFailure(e.statusCode, e.message),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          categoriesARS: ApiRequestStatusFailure(null, e.toString()),
        ),
      );
    }
  }

  Future<void> _onFetchProductsByCategory(
    _FetchProductsByCategory event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(productsByCategoryARS: ApiRequestStatusLoading()));

    try {
      final response = await _dataManager.getProductsByCategory(
        event.categorySlug,
      );
      emit(
        state.copyWith(
          productsByCategoryARS: ApiRequestStatusSuccess(),
          productByCategory: response,
        ),
      );
    } on ApiException catch (e) {
      emit(
        state.copyWith(
          productsByCategoryARS: ApiRequestStatusFailure(
            e.statusCode,
            e.message,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          productsByCategoryARS: ApiRequestStatusFailure(null, e.toString()),
        ),
      );
    }
  }

  Future<void> _onFetchProductDetails(
    _FetchProductDetails event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(productDetailARS: ApiRequestStatusLoading()));

    try {
      final product = await _dataManager.getProductById(event.productId);
      emit(
        state.copyWith(
          productDetailARS: ApiRequestStatusSuccess(),
          productDetail: product,
        ),
      );
    } on ApiException catch (e) {
      emit(
        state.copyWith(
          productDetailARS: ApiRequestStatusFailure(e.statusCode, e.message),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          productDetailARS: ApiRequestStatusFailure(null, e.toString()),
        ),
      );
    }
  }

  Future<void> _onToggleFavoriteProduct(
    _ToggleFavoriteProduct event,
    Emitter<HomeState> emit,
  ) async {
    final currentFavorites = state.favoriteProducts;
    final isFavorite = currentFavorites.any((p) => p.id == event.product.id);

    List<Product> updatedFavorites;

    if (isFavorite) {
      updatedFavorites =
          currentFavorites.where((p) => p.id != event.product.id).toList();
    } else {
      updatedFavorites = [...currentFavorites, event.product];
    }

    emit(state.copyWith(favoriteProducts: updatedFavorites));
  }

  Future<void> _onSearch(_OnSearch event, Emitter<HomeState> emit) async {
    final query = event.query.trim().toLowerCase();

    if (query.isEmpty) {
      emit(
        state.copyWith(
          searchQuery: '',
          searchResults: [],
          searchCategoryResults: [],
        ),
      );
      return;
    }

    if (event.searchType == SearchType.PRODUCTS) {
      final allProducts = state.product?.products ?? [];
      final nonNullProducts = allProducts.whereType<Product>().toList();

      final filteredProducts =
          nonNullProducts.where((product) {
            final title = product.title?.trim().toLowerCase() ?? '';
            return title.contains(query);
          }).toList();

      emit(
        state.copyWith(
          searchQuery: query,
          searchResults: filteredProducts,
          searchCategoryResults: [],
        ),
      );
    } else if (event.searchType == SearchType.CATEGORIES) {
      final allCategories = state.categories;

      final filteredCategories =
          allCategories.where((category) {
            final name = category.name?.trim().toLowerCase() ?? '';
            return name.contains(query);
          }).toList();

      emit(
        state.copyWith(
          searchQuery: query,
          searchResults: [],
          searchCategoryResults: filteredCategories,
        ),
      );
    } else if (event.searchType == SearchType.FAVOURITES) {
      final favoriteProducts = state.favoriteProducts;

      final filteredFavorites =
          favoriteProducts.where((product) {
            final title = product.title?.trim().toLowerCase() ?? '';
            return title.contains(query);
          }).toList();

      emit(
        state.copyWith(
          searchQuery: query,
          searchResults: filteredFavorites,
          searchCategoryResults: [],
        ),
      );
    }
  }

  Future<void> _onClearSearch(
    _ClearSearch event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        searchQuery: '',
        searchResults: [],
        searchCategoryResults: [],
      ),
    );
  }
}
