part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.fetchProducts({
    required int limit,
    required int skip,
  }) = _FetchProducts;

  const factory HomeEvent.fetchCategories() = _FetchCategoriesEvent;

  const factory HomeEvent.fetchProductsByCategory(String categorySlug) =
      _FetchProductsByCategory;

  const factory HomeEvent.fetchProductDetails(int productId) =
      _FetchProductDetails;

  const factory HomeEvent.toggleFavoriteProduct(Product product) =
      _ToggleFavoriteProduct;

  const factory HomeEvent.onSearch({
    required String query,
    required SearchType searchType,
  }) = _OnSearch;

  const factory HomeEvent.clearSearch() = _ClearSearch;

}
