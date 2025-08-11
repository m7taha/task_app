import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mt_test_task/helper/constant/colors_resource.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCachedImage extends StatelessWidget {
  final String imageUrl;
  final double height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const CustomCachedImage({
    super.key,
    required this.imageUrl,
    required this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: height,
        width: width,
        fit: fit,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: ColorsResource.BORDER_GREY,
          highlightColor: ColorsResource.BORDER_GREY,
          child: Container(
            height: height,
            width: width,
            color: ColorsResource.WHITE,
          ),
        ),
        errorWidget: (context, url, error) => Icon(Icons.error, size: 24.sp),
      ),
    );
  }
}
