import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/constants_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';
import '../../../helper/constant/images_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(ImagesResource.SPLASH_IMAGE, fit: BoxFit.cover),
          SvgPicture.asset(
            ImagesResource.SPLASH_IMAGE_OVERLAY,
            fit: BoxFit.cover,
          ),

          Positioned(
            top: DimensionsResource.D_60.h,
            left: DimensionsResource.D_0,
            right: DimensionsResource.D_0,
            child: Text(
              StringsResource.MY_STORE,
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                fontSize: DimensionsResource.D_50.sp,
                fontWeight: FontWeight.w400,
                color: ColorsResource.COLOR_BLACK,
              ),
            ),
          ),

          Positioned(
            bottom: DimensionsResource.D_250.h,
            left: DimensionsResource.D_0,
            right: DimensionsResource.D_0,
            child: Text(
              StringsResource.SPLASH_SUBTITLE,
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                fontSize: DimensionsResource.D_14.sp,
                fontWeight: FontWeight.w600,
                color: ColorsResource.WHITE,
              ),
            ),
          ),

          Positioned(
            bottom: DimensionsResource.D_160.h,
            left: DimensionsResource.D_31.w,
            right: DimensionsResource.D_31.w,
            child: Text(
              StringsResource.SPLASH_DESC,
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                fontSize: DimensionsResource.D_14.sp,
                fontWeight: FontWeight.w600,
                color: ColorsResource.WHITE,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToHome() {
    Future.delayed(const Duration(seconds: ConstantsResource.SPLASH_DELAY), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }
}
