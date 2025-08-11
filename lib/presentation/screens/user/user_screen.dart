import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/helper/constant/colors_resource.dart';
import 'package:mt_test_task/helper/constant/dimensions_resource.dart';
import 'package:mt_test_task/helper/constant/images_resource.dart';

import '../../../helper/constant/strings_resource.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(DimensionsResource.D_20.h),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Text(
                  StringsResource.NAME,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: DimensionsResource.D_24.sp,
                    fontWeight: FontWeight.w600,
                    color: ColorsResource.COLOR_BLACK,
                  ),
                ),
              ),
              SizedBox(height: DimensionsResource.D_30.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(DimensionsResource.D_18.h),
                decoration: BoxDecoration(
                  color: ColorsResource.COLOR_BLACK,
                  borderRadius: BorderRadius.circular(DimensionsResource.D_7),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: DimensionsResource.D_40,
                      backgroundColor: ColorsResource.WHITE,
                    ),
                    SizedBox(width: DimensionsResource.D_20.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          StringsResource.NAME,
                          style: GoogleFonts.poppins(
                            fontSize: DimensionsResource.D_15.sp,
                            fontWeight: FontWeight.w600,
                            color: ColorsResource.WHITE,
                          ),
                        ),
                        SizedBox(height: DimensionsResource.D_3.h),
                        Text(
                          StringsResource.EMAIL,
                          style: GoogleFonts.poppins(
                            fontSize: DimensionsResource.D_11.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorsResource.WHITE,
                          ),
                        ),
                        Text(
                          StringsResource.PHONE_NUMBER,
                          style: GoogleFonts.poppins(
                            fontSize: DimensionsResource.D_11.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorsResource.WHITE,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: DimensionsResource.D_60.h),
              Padding(
                padding: EdgeInsets.only(
                  left: DimensionsResource.D_20.w,
                  bottom: DimensionsResource.D_30.h,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(ImagesResource.SETTINGS_ICON),
                    SizedBox(width: DimensionsResource.D_12.w),
                    Text(
                      StringsResource.ACCOUNT_SETTINGS,
                      style: GoogleFonts.poppins(
                        fontSize: DimensionsResource.D_14.sp,
                        fontWeight: FontWeight.w400,
                        color: ColorsResource.COLOR_BLACK,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: DimensionsResource.D_20.w,
                  bottom: DimensionsResource.D_30.h,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(ImagesResource.CARD_ICON),
                    SizedBox(width: DimensionsResource.D_12.w),
                    Text(
                      StringsResource.PAYMENT_METHODS,
                      style: GoogleFonts.poppins(
                        fontSize: DimensionsResource.D_14.sp,
                        fontWeight: FontWeight.w400,
                        color: ColorsResource.COLOR_BLACK,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: DimensionsResource.D_20.w,
                  bottom: DimensionsResource.D_30.h,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(ImagesResource.SUPPORT_ICON),
                    SizedBox(width: DimensionsResource.D_12.w),
                    Text(
                      StringsResource.SUPPORT,
                      style: GoogleFonts.poppins(
                        fontSize: DimensionsResource.D_14.sp,
                        fontWeight: FontWeight.w400,
                        color: ColorsResource.COLOR_BLACK,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
