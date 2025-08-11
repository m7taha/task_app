import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/helper/constant/images_resource.dart';
import 'package:mt_test_task/presentation/widgets/custom_cache_image.dart';

import '../../../businessLogic/api_request_status.dart';
import '../../../businessLogic/bloc/home_bloc.dart';
import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../../helper/enum/network_status.dart';
import '../../../main.dart';
import '../../widgets/custom_snackbar.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    if (networkStatusService.networkStatus == NetworkStatus.ONLINE) {
      context.read<HomeBloc>().add(
        HomeEvent.fetchProductDetails(widget.productId),
      );
    } else {
      CustomSnackbar.show(context, message: StringsResource.NO_INTERNET_MSG);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.WHITE,
      appBar: AppBar(
        backgroundColor: ColorsResource.WHITE,
        leading: Padding(
          padding: EdgeInsets.only(left: DimensionsResource.D_5.w),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: ColorsResource.COLOR_BLACK,
              size: DimensionsResource.D_24.sp,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),

        centerTitle: true,
        title: Text(
          StringsResource.PRODUCT_DETAILS,
          style: GoogleFonts.playfairDisplay(
            fontSize: DimensionsResource.D_24.sp,
            fontWeight: FontWeight.w600,
            color: ColorsResource.COLOR_BLACK,
          ),
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            final status = state.productDetailARS;

            if (status is ApiRequestStatusFailure) {
              CustomSnackbar.show(
                context,
                message: 'Error: ${status.errorMessage}',
              );
            }
          },
          builder: (context, state) {
            final status = state.productDetailARS;
            final isFavorited = state.favoriteProducts.any(
              (p) => p.id == state.productDetail?.id,
            );

            if (status is ApiRequestStatusLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (status is ApiRequestStatusSuccess) {
              final product = state.productDetail;
              if (product == null) {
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

              return SingleChildScrollView(
                padding: EdgeInsets.all(DimensionsResource.D_20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CustomCachedImage(
                        imageUrl: product.images?.first ?? '',
                        height: DimensionsResource.D_200.h,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          StringsResource.PRODUCT_DETAIL,
                          style: GoogleFonts.poppins(
                            fontSize: DimensionsResource.D_20.sp,
                            color: ColorsResource.COLOR_BLACK,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            context.read<HomeBloc>().add(
                              HomeEvent.toggleFavoriteProduct(product),
                            );
                          },
                          child:
                              isFavorited
                                  ? SvgPicture.asset(
                                    ImagesResource.FILLED_HEART_ICON,
                                  )
                                  : SvgPicture.asset(
                                    ImagesResource.OUTLINED_HEART_ICON,
                                  ),
                        ),
                      ],
                    ),
                    SizedBox(height: DimensionsResource.D_10.h),

                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: StringsResource.PRICE,
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_13.sp,
                              color: ColorsResource.COLOR_BLACK,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\$${product.price?.toStringAsFixed(2) ?? ''}',
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_11.sp,
                              fontWeight: FontWeight.w400,
                              color: ColorsResource.COLOR_BLACK,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: DimensionsResource.D_10.h),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: StringsResource.BRAND,
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_13.sp,
                              color: ColorsResource.COLOR_BLACK,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: product.brand ?? '',
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_11.sp,
                              fontWeight: FontWeight.w400,
                              color: ColorsResource.COLOR_BLACK,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: DimensionsResource.D_10.h),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: StringsResource.CATEGORY,
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_13.sp,
                              color: ColorsResource.COLOR_BLACK,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: product.category ?? '',
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_11.sp,
                              fontWeight: FontWeight.w400,
                              color: ColorsResource.COLOR_BLACK,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: DimensionsResource.D_10.h),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: StringsResource.DESCRIPTION,
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_13.sp,
                              color: ColorsResource.COLOR_BLACK,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: product.description ?? '',
                            style: GoogleFonts.poppins(
                              fontSize: DimensionsResource.D_11.sp,
                              fontWeight: FontWeight.w400,
                              color: ColorsResource.COLOR_BLACK,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: DimensionsResource.D_10.h),
                    Text(
                      StringsResource.PRODUCT_GALLERY,
                      style: GoogleFonts.poppins(
                        fontSize: DimensionsResource.D_13.sp,
                        color: ColorsResource.COLOR_BLACK,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: DimensionsResource.D_10.h),

                    MasonryGridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      // disable inner scroll
                      mainAxisSpacing: 4,
                      crossAxisSpacing: 4,
                      crossAxisCount: 2,
                      itemCount: product.images?.length ?? 0,
                      itemBuilder: (context, index) {
                        final image = product.images?[index];
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(
                            DimensionsResource.D_8,
                          ),
                          child: CustomCachedImage(
                            imageUrl: image ?? '',
                            height: DimensionsResource.D_150.h,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
