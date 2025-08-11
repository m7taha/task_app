import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/helper/constant/colors_resource.dart';
import 'package:mt_test_task/helper/constant/dimensions_resource.dart';
import 'package:mt_test_task/presentation/widgets/custom_cache_image.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double price;
  final double rating;
  final String brand;
  final String category;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.rating,
    required this.brand,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: DimensionsResource.D_10.h),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: ColorsResource.BORDER_GREY, width: 2),
        // border here
        borderRadius: BorderRadius.circular(DimensionsResource.D_12),
      ),
      color: ColorsResource.WHITE,
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(DimensionsResource.D_15.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: DimensionsResource.D_20.w,
              ),
              child: Center(
                child: CustomCachedImage(
                  imageUrl: imageUrl,
                  height: DimensionsResource.D_180.h,
                ),
              ),
            ),
            SizedBox(height: DimensionsResource.D_8.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: DimensionsResource.D_14.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorsResource.COLOR_BLACK,
                    ),
                    maxLines: 2,
                    overflow:
                        TextOverflow
                            .ellipsis,
                  ),
                ),

                Text(
                  "\$${price.toStringAsFixed(2)}",
                  style: GoogleFonts.poppins(
                    fontSize: DimensionsResource.D_15.sp,
                    fontWeight: FontWeight.w600,
                    color: ColorsResource.COLOR_BLACK,
                  ),
                ),
              ],
            ),
            SizedBox(height: DimensionsResource.D_6.h),
            RatingBarIndicator(
              rating: rating,
              itemCount: 5,
              itemSize: DimensionsResource.D_15,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder:
                  (context, _) => const Icon(Icons.star, color: Colors.amber),
            ),
            SizedBox(height: DimensionsResource.D_6.h),
            Text(
              "by $brand",
              style: GoogleFonts.poppins(
                fontSize: DimensionsResource.D_10.sp,
                fontWeight: FontWeight.w400,
                color: ColorsResource.COLOR_GREY,
              ),
            ),
            SizedBox(height: DimensionsResource.D_8.h),
            Text(
              category,
              style: GoogleFonts.poppins(
                fontSize: DimensionsResource.D_10.sp,
                fontWeight: FontWeight.w400,
                color: ColorsResource.COLOR_BLACK,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
