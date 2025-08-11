part of 'home_bloc.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(InitialApiRequestStatus()) ApiRequestStatus productsARS,
    ProductResponse? product,
    @Default(InitialApiRequestStatus()) ApiRequestStatus categoriesARS,
    @Default([]) List<CategoryModel> categories,
    @Default(InitialApiRequestStatus()) ApiRequestStatus productsByCategoryARS,
    ProductResponse? productByCategory,
    @Default(InitialApiRequestStatus()) ApiRequestStatus productDetailARS,
    Product? productDetail,
    @Default([]) List<Product> favoriteProducts,
    @Default('') String searchQuery,
    @Default([]) List<Product> searchResults,
    @Default([]) List<CategoryModel> searchCategoryResults,
  }) = _HomeState;
}
