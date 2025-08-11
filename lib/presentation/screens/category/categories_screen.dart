import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/businessLogic/api_request_status.dart';
import 'package:mt_test_task/businessLogic/bloc/home_bloc.dart';
import 'package:mt_test_task/presentation/screens/category/products_by_category_screen.dart';
import 'package:mt_test_task/presentation/widgets/custom_snackbar.dart';

import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../../helper/enum/network_status.dart';
import '../../../helper/enum/search_type.dart';
import '../../../main.dart';
import '../../widgets/custom_search_bar.dart' show CustomSearchBar;

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    if (networkStatusService.networkStatus == NetworkStatus.ONLINE) {
      context.read<HomeBloc>().add(HomeEvent.fetchCategories());
    } else {
      CustomSnackbar.show(context, message: StringsResource.NO_INTERNET_MSG);
    }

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
      body: SafeArea(
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            final status = state.categoriesARS;
            if (status is ApiRequestStatusFailure) {
              CustomSnackbar.show(
                context,
                message: 'Error: ${status.errorMessage}',
              );
            }
          },
          builder: (context, state) {
            final status = state.categoriesARS;
            final categories =
                state.searchQuery.isNotEmpty
                    ? state.searchCategoryResults
                    : state.categories;

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: DimensionsResource.D_20.w,
                vertical: DimensionsResource.D_10.h,
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      StringsResource.CATEGORIES,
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
                          searchType: SearchType.CATEGORIES,
                          query: value,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: DimensionsResource.D_10.h),
                  Expanded(
                    child: () {
                      if (status is ApiRequestStatusLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (status is ApiRequestStatusSuccess) {
                        if (categories.isEmpty) {
                          return Center(
                            child: Text(
                              StringsResource.NO_CATEGORIES_FOUND,
                              style: GoogleFonts.poppins(
                                fontSize: DimensionsResource.D_14.sp,
                                fontWeight: FontWeight.w400,
                                color: ColorsResource.COLOR_BLACK,
                              ),
                            ),
                          );
                        }
                        return GridView.builder(
                          padding: EdgeInsets.all(DimensionsResource.D_12.h),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1,
                                crossAxisSpacing: 35,
                                mainAxisSpacing: 20,
                              ),
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            return GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) => ProductsByCategoryScreen(
                                          categorySlug: category.slug,
                                          categoryName: category.name,
                                        ),
                                  ),
                                );
                              },
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      DimensionsResource.D_6,
                                    ),
                                    child: Image.network(
                                      category.url,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (
                                            context,
                                            error,
                                            stackTrace,
                                          ) => Container(
                                            color: ColorsResource.BORDER_GREY,
                                            child: const Center(
                                              child: Icon(
                                                Icons.broken_image,
                                                color: Colors.redAccent,
                                                size: DimensionsResource.D_40,
                                              ),
                                            ),
                                          ),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        DimensionsResource.D_6,
                                      ),
                                      gradient: LinearGradient(
                                        colors: [
                                          ColorsResource.COLOR_BLACK
                                              .withOpacity(0.6),
                                          ColorsResource.TRANSPARENT_COLOR,
                                        ],
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.bottomLeft,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: DimensionsResource.D_20.h,
                                        horizontal: DimensionsResource.D_15.w,
                                      ),
                                      child: Text(
                                        category.name,
                                        style: GoogleFonts.poppins(
                                          fontSize: DimensionsResource.D_12.sp,
                                          fontWeight: FontWeight.w600,
                                          color: ColorsResource.WHITE,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }
                      return const SizedBox.shrink();
                    }(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
