import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/businessLogic/bloc/home_bloc.dart';
import 'package:mt_test_task/helper/constant/dimensions_resource.dart';
import 'package:mt_test_task/presentation/widgets/custom_cache_image.dart';

import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../../helper/enum/search_type.dart';
import '../../widgets/custom_search_bar.dart' show CustomSearchBar;

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const HomeEvent.clearSearch());
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.WHITE,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final favorites =
              state.searchQuery.isNotEmpty
                  ? state.searchResults
                  : state.favoriteProducts;

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(DimensionsResource.D_20.h),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      StringsResource.FAVOURITES,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: DimensionsResource.D_24.sp,
                        fontWeight: FontWeight.w600,
                        color: ColorsResource.COLOR_BLACK,
                      ),
                    ),
                  ),
                  SizedBox(height: DimensionsResource.D_10.h),
                  CustomSearchBar(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    hintText: StringsResource.SEARCH,
                    onChanged: (value) {
                      context.read<HomeBloc>().add(
                        HomeEvent.onSearch(
                          searchType: SearchType.FAVOURITES,
                          query: value,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: DimensionsResource.D_10.h),
                  Expanded(
                    child:
                        state.favoriteProducts.isEmpty ||
                                (state.searchResults.isEmpty &&
                                    state.searchQuery.isNotEmpty)
                            ? Center(
                              child: Text(
                                StringsResource.NO_FAVS_FOUND,
                                style: GoogleFonts.poppins(
                                  fontSize: DimensionsResource.D_14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: ColorsResource.COLOR_BLACK,
                                ),
                              ),
                            )
                            : ListView.builder(
                              itemCount: favorites.length,
                              padding: EdgeInsets.symmetric(
                                vertical: DimensionsResource.D_10.h,
                              ),
                              itemBuilder: (context, index) {
                                final product = favorites[index];

                                return Card(
                                  margin: EdgeInsets.symmetric(
                                    vertical: DimensionsResource.D_10.h,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                      color: ColorsResource.BORDER_GREY,
                                      width: 2,
                                    ),
                                    // border here
                                    borderRadius: BorderRadius.circular(
                                      DimensionsResource.D_12,
                                    ),
                                  ),
                                  color: ColorsResource.WHITE,
                                  elevation: 0,
                                  child: Padding(
                                    padding: EdgeInsets.all(
                                      DimensionsResource.D_12.h,
                                    ),
                                    child: Row(
                                      children: [
                                        // Circular image
                                        ClipOval(
                                          child: CustomCachedImage(
                                            imageUrl:
                                                product.images?.first ?? '',
                                            width: DimensionsResource.D_60.w,
                                            height: DimensionsResource.D_60.h,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        SizedBox(
                                          width: DimensionsResource.D_12.w,
                                        ),

                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.title ?? '',
                                                style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize:
                                                      DimensionsResource
                                                          .D_14
                                                          .sp,
                                                  color:
                                                      ColorsResource
                                                          .COLOR_BLACK,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              SizedBox(
                                                height:
                                                    DimensionsResource.D_2.h,
                                              ),
                                              Text(
                                                '\$${product.price?.toStringAsFixed(2) ?? 'N/A'}',
                                                style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize:
                                                      DimensionsResource
                                                          .D_12
                                                          .sp,
                                                  color:
                                                      ColorsResource
                                                          .COLOR_BLACK,
                                                ),
                                              ),
                                              SizedBox(
                                                height:
                                                    DimensionsResource.D_2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Text(
                                                    '\$${product.rating ?? ''}',
                                                    style: GoogleFonts.poppins(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize:
                                                          DimensionsResource
                                                              .D_12
                                                              .sp,
                                                      color:
                                                          ColorsResource
                                                              .COLOR_BLACK,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width:
                                                        DimensionsResource
                                                            .D_6
                                                            .h,
                                                  ),
                                                  RatingBarIndicator(
                                                    rating: product.rating ?? 0,
                                                    itemCount: 5,
                                                    itemSize:
                                                        DimensionsResource.D_15,
                                                    physics:
                                                        const NeverScrollableScrollPhysics(),
                                                    itemBuilder:
                                                        (context, _) =>
                                                            const Icon(
                                                              Icons.star,
                                                              color:
                                                                  Colors.amber,
                                                            ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),

                                        IconButton(
                                          icon: const Icon(
                                            Icons.favorite,
                                            color: Colors.red,
                                          ),
                                          onPressed: () {
                                            context.read<HomeBloc>().add(
                                              HomeEvent.toggleFavoriteProduct(
                                                product,
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
