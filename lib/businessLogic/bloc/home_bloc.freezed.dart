// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventCopyWith<$Res> {
  factory $HomeEventCopyWith(HomeEvent value, $Res Function(HomeEvent) then) =
      _$HomeEventCopyWithImpl<$Res, HomeEvent>;
}

/// @nodoc
class _$HomeEventCopyWithImpl<$Res, $Val extends HomeEvent>
    implements $HomeEventCopyWith<$Res> {
  _$HomeEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$FetchProductsImplCopyWith<$Res> {
  factory _$$FetchProductsImplCopyWith(
          _$FetchProductsImpl value, $Res Function(_$FetchProductsImpl) then) =
      __$$FetchProductsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int limit, int skip});
}

/// @nodoc
class __$$FetchProductsImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$FetchProductsImpl>
    implements _$$FetchProductsImplCopyWith<$Res> {
  __$$FetchProductsImplCopyWithImpl(
      _$FetchProductsImpl _value, $Res Function(_$FetchProductsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = null,
    Object? skip = null,
  }) {
    return _then(_$FetchProductsImpl(
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      skip: null == skip
          ? _value.skip
          : skip // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FetchProductsImpl implements _FetchProducts {
  const _$FetchProductsImpl({required this.limit, required this.skip});

  @override
  final int limit;
  @override
  final int skip;

  @override
  String toString() {
    return 'HomeEvent.fetchProducts(limit: $limit, skip: $skip)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchProductsImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.skip, skip) || other.skip == skip));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit, skip);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchProductsImplCopyWith<_$FetchProductsImpl> get copyWith =>
      __$$FetchProductsImplCopyWithImpl<_$FetchProductsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return fetchProducts(limit, skip);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return fetchProducts?.call(limit, skip);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchProducts != null) {
      return fetchProducts(limit, skip);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return fetchProducts(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return fetchProducts?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchProducts != null) {
      return fetchProducts(this);
    }
    return orElse();
  }
}

abstract class _FetchProducts implements HomeEvent {
  const factory _FetchProducts(
      {required final int limit,
      required final int skip}) = _$FetchProductsImpl;

  int get limit;
  int get skip;
  @JsonKey(ignore: true)
  _$$FetchProductsImplCopyWith<_$FetchProductsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FetchCategoriesEventImplCopyWith<$Res> {
  factory _$$FetchCategoriesEventImplCopyWith(_$FetchCategoriesEventImpl value,
          $Res Function(_$FetchCategoriesEventImpl) then) =
      __$$FetchCategoriesEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchCategoriesEventImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$FetchCategoriesEventImpl>
    implements _$$FetchCategoriesEventImplCopyWith<$Res> {
  __$$FetchCategoriesEventImplCopyWithImpl(_$FetchCategoriesEventImpl _value,
      $Res Function(_$FetchCategoriesEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$FetchCategoriesEventImpl implements _FetchCategoriesEvent {
  const _$FetchCategoriesEventImpl();

  @override
  String toString() {
    return 'HomeEvent.fetchCategories()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchCategoriesEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return fetchCategories();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return fetchCategories?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchCategories != null) {
      return fetchCategories();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return fetchCategories(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return fetchCategories?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchCategories != null) {
      return fetchCategories(this);
    }
    return orElse();
  }
}

abstract class _FetchCategoriesEvent implements HomeEvent {
  const factory _FetchCategoriesEvent() = _$FetchCategoriesEventImpl;
}

/// @nodoc
abstract class _$$FetchProductsByCategoryImplCopyWith<$Res> {
  factory _$$FetchProductsByCategoryImplCopyWith(
          _$FetchProductsByCategoryImpl value,
          $Res Function(_$FetchProductsByCategoryImpl) then) =
      __$$FetchProductsByCategoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String categorySlug});
}

/// @nodoc
class __$$FetchProductsByCategoryImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$FetchProductsByCategoryImpl>
    implements _$$FetchProductsByCategoryImplCopyWith<$Res> {
  __$$FetchProductsByCategoryImplCopyWithImpl(
      _$FetchProductsByCategoryImpl _value,
      $Res Function(_$FetchProductsByCategoryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categorySlug = null,
  }) {
    return _then(_$FetchProductsByCategoryImpl(
      null == categorySlug
          ? _value.categorySlug
          : categorySlug // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FetchProductsByCategoryImpl implements _FetchProductsByCategory {
  const _$FetchProductsByCategoryImpl(this.categorySlug);

  @override
  final String categorySlug;

  @override
  String toString() {
    return 'HomeEvent.fetchProductsByCategory(categorySlug: $categorySlug)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchProductsByCategoryImpl &&
            (identical(other.categorySlug, categorySlug) ||
                other.categorySlug == categorySlug));
  }

  @override
  int get hashCode => Object.hash(runtimeType, categorySlug);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchProductsByCategoryImplCopyWith<_$FetchProductsByCategoryImpl>
      get copyWith => __$$FetchProductsByCategoryImplCopyWithImpl<
          _$FetchProductsByCategoryImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return fetchProductsByCategory(categorySlug);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return fetchProductsByCategory?.call(categorySlug);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchProductsByCategory != null) {
      return fetchProductsByCategory(categorySlug);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return fetchProductsByCategory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return fetchProductsByCategory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchProductsByCategory != null) {
      return fetchProductsByCategory(this);
    }
    return orElse();
  }
}

abstract class _FetchProductsByCategory implements HomeEvent {
  const factory _FetchProductsByCategory(final String categorySlug) =
      _$FetchProductsByCategoryImpl;

  String get categorySlug;
  @JsonKey(ignore: true)
  _$$FetchProductsByCategoryImplCopyWith<_$FetchProductsByCategoryImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FetchProductDetailsImplCopyWith<$Res> {
  factory _$$FetchProductDetailsImplCopyWith(_$FetchProductDetailsImpl value,
          $Res Function(_$FetchProductDetailsImpl) then) =
      __$$FetchProductDetailsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class __$$FetchProductDetailsImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$FetchProductDetailsImpl>
    implements _$$FetchProductDetailsImplCopyWith<$Res> {
  __$$FetchProductDetailsImplCopyWithImpl(_$FetchProductDetailsImpl _value,
      $Res Function(_$FetchProductDetailsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
  }) {
    return _then(_$FetchProductDetailsImpl(
      null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FetchProductDetailsImpl implements _FetchProductDetails {
  const _$FetchProductDetailsImpl(this.productId);

  @override
  final int productId;

  @override
  String toString() {
    return 'HomeEvent.fetchProductDetails(productId: $productId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchProductDetailsImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchProductDetailsImplCopyWith<_$FetchProductDetailsImpl> get copyWith =>
      __$$FetchProductDetailsImplCopyWithImpl<_$FetchProductDetailsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return fetchProductDetails(productId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return fetchProductDetails?.call(productId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchProductDetails != null) {
      return fetchProductDetails(productId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return fetchProductDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return fetchProductDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (fetchProductDetails != null) {
      return fetchProductDetails(this);
    }
    return orElse();
  }
}

abstract class _FetchProductDetails implements HomeEvent {
  const factory _FetchProductDetails(final int productId) =
      _$FetchProductDetailsImpl;

  int get productId;
  @JsonKey(ignore: true)
  _$$FetchProductDetailsImplCopyWith<_$FetchProductDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleFavoriteProductImplCopyWith<$Res> {
  factory _$$ToggleFavoriteProductImplCopyWith(
          _$ToggleFavoriteProductImpl value,
          $Res Function(_$ToggleFavoriteProductImpl) then) =
      __$$ToggleFavoriteProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Product product});

  $ProductCopyWith<$Res> get product;
}

/// @nodoc
class __$$ToggleFavoriteProductImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$ToggleFavoriteProductImpl>
    implements _$$ToggleFavoriteProductImplCopyWith<$Res> {
  __$$ToggleFavoriteProductImplCopyWithImpl(_$ToggleFavoriteProductImpl _value,
      $Res Function(_$ToggleFavoriteProductImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
  }) {
    return _then(_$ToggleFavoriteProductImpl(
      null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as Product,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductCopyWith<$Res> get product {
    return $ProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value));
    });
  }
}

/// @nodoc

class _$ToggleFavoriteProductImpl implements _ToggleFavoriteProduct {
  const _$ToggleFavoriteProductImpl(this.product);

  @override
  final Product product;

  @override
  String toString() {
    return 'HomeEvent.toggleFavoriteProduct(product: $product)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToggleFavoriteProductImpl &&
            (identical(other.product, product) || other.product == product));
  }

  @override
  int get hashCode => Object.hash(runtimeType, product);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ToggleFavoriteProductImplCopyWith<_$ToggleFavoriteProductImpl>
      get copyWith => __$$ToggleFavoriteProductImplCopyWithImpl<
          _$ToggleFavoriteProductImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return toggleFavoriteProduct(product);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return toggleFavoriteProduct?.call(product);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (toggleFavoriteProduct != null) {
      return toggleFavoriteProduct(product);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return toggleFavoriteProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return toggleFavoriteProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (toggleFavoriteProduct != null) {
      return toggleFavoriteProduct(this);
    }
    return orElse();
  }
}

abstract class _ToggleFavoriteProduct implements HomeEvent {
  const factory _ToggleFavoriteProduct(final Product product) =
      _$ToggleFavoriteProductImpl;

  Product get product;
  @JsonKey(ignore: true)
  _$$ToggleFavoriteProductImplCopyWith<_$ToggleFavoriteProductImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSearchImplCopyWith<$Res> {
  factory _$$OnSearchImplCopyWith(
          _$OnSearchImpl value, $Res Function(_$OnSearchImpl) then) =
      __$$OnSearchImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query, SearchType searchType});
}

/// @nodoc
class __$$OnSearchImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$OnSearchImpl>
    implements _$$OnSearchImplCopyWith<$Res> {
  __$$OnSearchImplCopyWithImpl(
      _$OnSearchImpl _value, $Res Function(_$OnSearchImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? searchType = null,
  }) {
    return _then(_$OnSearchImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      searchType: null == searchType
          ? _value.searchType
          : searchType // ignore: cast_nullable_to_non_nullable
              as SearchType,
    ));
  }
}

/// @nodoc

class _$OnSearchImpl implements _OnSearch {
  const _$OnSearchImpl({required this.query, required this.searchType});

  @override
  final String query;
  @override
  final SearchType searchType;

  @override
  String toString() {
    return 'HomeEvent.onSearch(query: $query, searchType: $searchType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSearchImpl &&
            (identical(other.query, query) || other.query == query) &&
            (identical(other.searchType, searchType) ||
                other.searchType == searchType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query, searchType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSearchImplCopyWith<_$OnSearchImpl> get copyWith =>
      __$$OnSearchImplCopyWithImpl<_$OnSearchImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return onSearch(query, searchType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return onSearch?.call(query, searchType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (onSearch != null) {
      return onSearch(query, searchType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return onSearch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return onSearch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (onSearch != null) {
      return onSearch(this);
    }
    return orElse();
  }
}

abstract class _OnSearch implements HomeEvent {
  const factory _OnSearch(
      {required final String query,
      required final SearchType searchType}) = _$OnSearchImpl;

  String get query;
  SearchType get searchType;
  @JsonKey(ignore: true)
  _$$OnSearchImplCopyWith<_$OnSearchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearSearchImplCopyWith<$Res> {
  factory _$$ClearSearchImplCopyWith(
          _$ClearSearchImpl value, $Res Function(_$ClearSearchImpl) then) =
      __$$ClearSearchImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearSearchImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$ClearSearchImpl>
    implements _$$ClearSearchImplCopyWith<$Res> {
  __$$ClearSearchImplCopyWithImpl(
      _$ClearSearchImpl _value, $Res Function(_$ClearSearchImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ClearSearchImpl implements _ClearSearch {
  const _$ClearSearchImpl();

  @override
  String toString() {
    return 'HomeEvent.clearSearch()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearSearchImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int skip) fetchProducts,
    required TResult Function() fetchCategories,
    required TResult Function(String categorySlug) fetchProductsByCategory,
    required TResult Function(int productId) fetchProductDetails,
    required TResult Function(Product product) toggleFavoriteProduct,
    required TResult Function(String query, SearchType searchType) onSearch,
    required TResult Function() clearSearch,
  }) {
    return clearSearch();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int skip)? fetchProducts,
    TResult? Function()? fetchCategories,
    TResult? Function(String categorySlug)? fetchProductsByCategory,
    TResult? Function(int productId)? fetchProductDetails,
    TResult? Function(Product product)? toggleFavoriteProduct,
    TResult? Function(String query, SearchType searchType)? onSearch,
    TResult? Function()? clearSearch,
  }) {
    return clearSearch?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int skip)? fetchProducts,
    TResult Function()? fetchCategories,
    TResult Function(String categorySlug)? fetchProductsByCategory,
    TResult Function(int productId)? fetchProductDetails,
    TResult Function(Product product)? toggleFavoriteProduct,
    TResult Function(String query, SearchType searchType)? onSearch,
    TResult Function()? clearSearch,
    required TResult orElse(),
  }) {
    if (clearSearch != null) {
      return clearSearch();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchProducts value) fetchProducts,
    required TResult Function(_FetchCategoriesEvent value) fetchCategories,
    required TResult Function(_FetchProductsByCategory value)
        fetchProductsByCategory,
    required TResult Function(_FetchProductDetails value) fetchProductDetails,
    required TResult Function(_ToggleFavoriteProduct value)
        toggleFavoriteProduct,
    required TResult Function(_OnSearch value) onSearch,
    required TResult Function(_ClearSearch value) clearSearch,
  }) {
    return clearSearch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchProducts value)? fetchProducts,
    TResult? Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult? Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult? Function(_FetchProductDetails value)? fetchProductDetails,
    TResult? Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult? Function(_OnSearch value)? onSearch,
    TResult? Function(_ClearSearch value)? clearSearch,
  }) {
    return clearSearch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchProducts value)? fetchProducts,
    TResult Function(_FetchCategoriesEvent value)? fetchCategories,
    TResult Function(_FetchProductsByCategory value)? fetchProductsByCategory,
    TResult Function(_FetchProductDetails value)? fetchProductDetails,
    TResult Function(_ToggleFavoriteProduct value)? toggleFavoriteProduct,
    TResult Function(_OnSearch value)? onSearch,
    TResult Function(_ClearSearch value)? clearSearch,
    required TResult orElse(),
  }) {
    if (clearSearch != null) {
      return clearSearch(this);
    }
    return orElse();
  }
}

abstract class _ClearSearch implements HomeEvent {
  const factory _ClearSearch() = _$ClearSearchImpl;
}

/// @nodoc
mixin _$HomeState {
  ApiRequestStatus get productsARS => throw _privateConstructorUsedError;
  ProductResponse? get product => throw _privateConstructorUsedError;
  ApiRequestStatus get categoriesARS => throw _privateConstructorUsedError;
  List<CategoryModel> get categories => throw _privateConstructorUsedError;
  ApiRequestStatus get productsByCategoryARS =>
      throw _privateConstructorUsedError;
  ProductResponse? get productByCategory => throw _privateConstructorUsedError;
  ApiRequestStatus get productDetailARS => throw _privateConstructorUsedError;
  Product? get productDetail => throw _privateConstructorUsedError;
  List<Product> get favoriteProducts => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  List<Product> get searchResults => throw _privateConstructorUsedError;
  List<CategoryModel> get searchCategoryResults =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HomeStateCopyWith<HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call(
      {ApiRequestStatus productsARS,
      ProductResponse? product,
      ApiRequestStatus categoriesARS,
      List<CategoryModel> categories,
      ApiRequestStatus productsByCategoryARS,
      ProductResponse? productByCategory,
      ApiRequestStatus productDetailARS,
      Product? productDetail,
      List<Product> favoriteProducts,
      String searchQuery,
      List<Product> searchResults,
      List<CategoryModel> searchCategoryResults});

  $ProductResponseCopyWith<$Res>? get product;
  $ProductResponseCopyWith<$Res>? get productByCategory;
  $ProductCopyWith<$Res>? get productDetail;
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productsARS = null,
    Object? product = freezed,
    Object? categoriesARS = null,
    Object? categories = null,
    Object? productsByCategoryARS = null,
    Object? productByCategory = freezed,
    Object? productDetailARS = null,
    Object? productDetail = freezed,
    Object? favoriteProducts = null,
    Object? searchQuery = null,
    Object? searchResults = null,
    Object? searchCategoryResults = null,
  }) {
    return _then(_value.copyWith(
      productsARS: null == productsARS
          ? _value.productsARS
          : productsARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      product: freezed == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductResponse?,
      categoriesARS: null == categoriesARS
          ? _value.categoriesARS
          : categoriesARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      categories: null == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      productsByCategoryARS: null == productsByCategoryARS
          ? _value.productsByCategoryARS
          : productsByCategoryARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      productByCategory: freezed == productByCategory
          ? _value.productByCategory
          : productByCategory // ignore: cast_nullable_to_non_nullable
              as ProductResponse?,
      productDetailARS: null == productDetailARS
          ? _value.productDetailARS
          : productDetailARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      productDetail: freezed == productDetail
          ? _value.productDetail
          : productDetail // ignore: cast_nullable_to_non_nullable
              as Product?,
      favoriteProducts: null == favoriteProducts
          ? _value.favoriteProducts
          : favoriteProducts // ignore: cast_nullable_to_non_nullable
              as List<Product>,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      searchResults: null == searchResults
          ? _value.searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<Product>,
      searchCategoryResults: null == searchCategoryResults
          ? _value.searchCategoryResults
          : searchCategoryResults // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductResponseCopyWith<$Res>? get product {
    if (_value.product == null) {
      return null;
    }

    return $ProductResponseCopyWith<$Res>(_value.product!, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductResponseCopyWith<$Res>? get productByCategory {
    if (_value.productByCategory == null) {
      return null;
    }

    return $ProductResponseCopyWith<$Res>(_value.productByCategory!, (value) {
      return _then(_value.copyWith(productByCategory: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductCopyWith<$Res>? get productDetail {
    if (_value.productDetail == null) {
      return null;
    }

    return $ProductCopyWith<$Res>(_value.productDetail!, (value) {
      return _then(_value.copyWith(productDetail: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeStateImplCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory _$$HomeStateImplCopyWith(
          _$HomeStateImpl value, $Res Function(_$HomeStateImpl) then) =
      __$$HomeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ApiRequestStatus productsARS,
      ProductResponse? product,
      ApiRequestStatus categoriesARS,
      List<CategoryModel> categories,
      ApiRequestStatus productsByCategoryARS,
      ProductResponse? productByCategory,
      ApiRequestStatus productDetailARS,
      Product? productDetail,
      List<Product> favoriteProducts,
      String searchQuery,
      List<Product> searchResults,
      List<CategoryModel> searchCategoryResults});

  @override
  $ProductResponseCopyWith<$Res>? get product;
  @override
  $ProductResponseCopyWith<$Res>? get productByCategory;
  @override
  $ProductCopyWith<$Res>? get productDetail;
}

/// @nodoc
class __$$HomeStateImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeStateImpl>
    implements _$$HomeStateImplCopyWith<$Res> {
  __$$HomeStateImplCopyWithImpl(
      _$HomeStateImpl _value, $Res Function(_$HomeStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productsARS = null,
    Object? product = freezed,
    Object? categoriesARS = null,
    Object? categories = null,
    Object? productsByCategoryARS = null,
    Object? productByCategory = freezed,
    Object? productDetailARS = null,
    Object? productDetail = freezed,
    Object? favoriteProducts = null,
    Object? searchQuery = null,
    Object? searchResults = null,
    Object? searchCategoryResults = null,
  }) {
    return _then(_$HomeStateImpl(
      productsARS: null == productsARS
          ? _value.productsARS
          : productsARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      product: freezed == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductResponse?,
      categoriesARS: null == categoriesARS
          ? _value.categoriesARS
          : categoriesARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      categories: null == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      productsByCategoryARS: null == productsByCategoryARS
          ? _value.productsByCategoryARS
          : productsByCategoryARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      productByCategory: freezed == productByCategory
          ? _value.productByCategory
          : productByCategory // ignore: cast_nullable_to_non_nullable
              as ProductResponse?,
      productDetailARS: null == productDetailARS
          ? _value.productDetailARS
          : productDetailARS // ignore: cast_nullable_to_non_nullable
              as ApiRequestStatus,
      productDetail: freezed == productDetail
          ? _value.productDetail
          : productDetail // ignore: cast_nullable_to_non_nullable
              as Product?,
      favoriteProducts: null == favoriteProducts
          ? _value._favoriteProducts
          : favoriteProducts // ignore: cast_nullable_to_non_nullable
              as List<Product>,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      searchResults: null == searchResults
          ? _value._searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<Product>,
      searchCategoryResults: null == searchCategoryResults
          ? _value._searchCategoryResults
          : searchCategoryResults // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
    ));
  }
}

/// @nodoc

class _$HomeStateImpl implements _HomeState {
  const _$HomeStateImpl(
      {this.productsARS = const InitialApiRequestStatus(),
      this.product,
      this.categoriesARS = const InitialApiRequestStatus(),
      final List<CategoryModel> categories = const [],
      this.productsByCategoryARS = const InitialApiRequestStatus(),
      this.productByCategory,
      this.productDetailARS = const InitialApiRequestStatus(),
      this.productDetail,
      final List<Product> favoriteProducts = const [],
      this.searchQuery = '',
      final List<Product> searchResults = const [],
      final List<CategoryModel> searchCategoryResults = const []})
      : _categories = categories,
        _favoriteProducts = favoriteProducts,
        _searchResults = searchResults,
        _searchCategoryResults = searchCategoryResults;

  @override
  @JsonKey()
  final ApiRequestStatus productsARS;
  @override
  final ProductResponse? product;
  @override
  @JsonKey()
  final ApiRequestStatus categoriesARS;
  final List<CategoryModel> _categories;
  @override
  @JsonKey()
  List<CategoryModel> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  @JsonKey()
  final ApiRequestStatus productsByCategoryARS;
  @override
  final ProductResponse? productByCategory;
  @override
  @JsonKey()
  final ApiRequestStatus productDetailARS;
  @override
  final Product? productDetail;
  final List<Product> _favoriteProducts;
  @override
  @JsonKey()
  List<Product> get favoriteProducts {
    if (_favoriteProducts is EqualUnmodifiableListView)
      return _favoriteProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteProducts);
  }

  @override
  @JsonKey()
  final String searchQuery;
  final List<Product> _searchResults;
  @override
  @JsonKey()
  List<Product> get searchResults {
    if (_searchResults is EqualUnmodifiableListView) return _searchResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchResults);
  }

  final List<CategoryModel> _searchCategoryResults;
  @override
  @JsonKey()
  List<CategoryModel> get searchCategoryResults {
    if (_searchCategoryResults is EqualUnmodifiableListView)
      return _searchCategoryResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchCategoryResults);
  }

  @override
  String toString() {
    return 'HomeState(productsARS: $productsARS, product: $product, categoriesARS: $categoriesARS, categories: $categories, productsByCategoryARS: $productsByCategoryARS, productByCategory: $productByCategory, productDetailARS: $productDetailARS, productDetail: $productDetail, favoriteProducts: $favoriteProducts, searchQuery: $searchQuery, searchResults: $searchResults, searchCategoryResults: $searchCategoryResults)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeStateImpl &&
            (identical(other.productsARS, productsARS) ||
                other.productsARS == productsARS) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.categoriesARS, categoriesARS) ||
                other.categoriesARS == categoriesARS) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            (identical(other.productsByCategoryARS, productsByCategoryARS) ||
                other.productsByCategoryARS == productsByCategoryARS) &&
            (identical(other.productByCategory, productByCategory) ||
                other.productByCategory == productByCategory) &&
            (identical(other.productDetailARS, productDetailARS) ||
                other.productDetailARS == productDetailARS) &&
            (identical(other.productDetail, productDetail) ||
                other.productDetail == productDetail) &&
            const DeepCollectionEquality()
                .equals(other._favoriteProducts, _favoriteProducts) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            const DeepCollectionEquality()
                .equals(other._searchResults, _searchResults) &&
            const DeepCollectionEquality()
                .equals(other._searchCategoryResults, _searchCategoryResults));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      productsARS,
      product,
      categoriesARS,
      const DeepCollectionEquality().hash(_categories),
      productsByCategoryARS,
      productByCategory,
      productDetailARS,
      productDetail,
      const DeepCollectionEquality().hash(_favoriteProducts),
      searchQuery,
      const DeepCollectionEquality().hash(_searchResults),
      const DeepCollectionEquality().hash(_searchCategoryResults));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      __$$HomeStateImplCopyWithImpl<_$HomeStateImpl>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState(
      {final ApiRequestStatus productsARS,
      final ProductResponse? product,
      final ApiRequestStatus categoriesARS,
      final List<CategoryModel> categories,
      final ApiRequestStatus productsByCategoryARS,
      final ProductResponse? productByCategory,
      final ApiRequestStatus productDetailARS,
      final Product? productDetail,
      final List<Product> favoriteProducts,
      final String searchQuery,
      final List<Product> searchResults,
      final List<CategoryModel> searchCategoryResults}) = _$HomeStateImpl;

  @override
  ApiRequestStatus get productsARS;
  @override
  ProductResponse? get product;
  @override
  ApiRequestStatus get categoriesARS;
  @override
  List<CategoryModel> get categories;
  @override
  ApiRequestStatus get productsByCategoryARS;
  @override
  ProductResponse? get productByCategory;
  @override
  ApiRequestStatus get productDetailARS;
  @override
  Product? get productDetail;
  @override
  List<Product> get favoriteProducts;
  @override
  String get searchQuery;
  @override
  List<Product> get searchResults;
  @override
  List<CategoryModel> get searchCategoryResults;
  @override
  @JsonKey(ignore: true)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
