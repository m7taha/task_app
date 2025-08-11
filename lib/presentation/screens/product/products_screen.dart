import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/businessLogic/bloc/home_bloc.dart';
import 'package:mt_test_task/presentation/screens/product/product_detail_screen.dart';
import 'package:mt_test_task/presentation/widgets/custom_search_bar.dart';

import '../../../businessLogic/api_request_status.dart';
import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../../helper/enum/network_status.dart';
import '../../../helper/enum/search_type.dart';
import '../../../main.dart';
import '../../widgets/custom_snackbar.dart';
import '../../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    if (networkStatusService.networkStatus == NetworkStatus.ONLINE) {
      context.read<HomeBloc>().add(
        const HomeEvent.fetchProducts(limit: 100, skip: 0),
      );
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
            final status = state.productsARS;
            if (status is ApiRequestStatusFailure) {
              CustomSnackbar.show(
                context,
                message: 'Error: ${status.errorMessage}',
              );
            }
          },
          builder: (context, state) {
            final status = state.productsARS;
            final products =
                state.searchQuery.isNotEmpty
                    ? state.searchResults
                    : state.product?.products ?? [];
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
                      StringsResource.PRODUCTS,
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
                          searchType: SearchType.PRODUCTS,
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
                        if (products.isEmpty) {
                          return Center(
                            child: Text(
                              StringsResource.NO_PRODUCTS_FOUND,
                              style: GoogleFonts.poppins(
                                fontSize: DimensionsResource.D_14.sp,
                                fontWeight: FontWeight.w400,
                                color: ColorsResource.COLOR_BLACK,
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            final product = products[index];
                            if (product == null) return const SizedBox();

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) => ProductDetailScreen(
                                          productId: product.id ?? 0,
                                        ),
                                  ),
                                );
                              },
                              child: ProductCard(
                                imageUrl: product.images?.first ?? '',
                                title: product.title ?? '',
                                price: product.price ?? 0,
                                rating: product.rating ?? 0,
                                brand: product.brand ?? '',
                                category: product.category ?? '',
                              ),
                            );
                          },
                        );
                      }
                      return const SizedBox();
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
