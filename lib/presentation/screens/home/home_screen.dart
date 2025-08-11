import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mt_test_task/helper/enum/navbar_items.dart';
import 'package:mt_test_task/presentation/screens/category/categories_screen.dart';
import 'package:mt_test_task/presentation/screens/favourite/favourites_screen.dart';
import 'package:mt_test_task/presentation/screens/product/products_screen.dart';
import 'package:mt_test_task/presentation/screens/user/user_screen.dart';

import '../../../businessLogic/cubit/navigationBarCubit/navigation_bar_cubit.dart';
import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';
import '../../../helper/constant/images_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../widgets/nav_bar_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBarCubit, NavigationBarState>(
      builder: (context, state) {
        return Scaffold(
          body: _getScreen(state.navbarItem),
          bottomNavigationBar: bottomNavBar(state, context),
        );
      },
    );
  }

  Widget _getScreen(NavbarItems item) {
    switch (item) {
      case NavbarItems.PRODUCTS:
        return const ProductsScreen();
      case NavbarItems.CATEGORIES:
        return const CategoriesScreen();
      case NavbarItems.FAVOURITES:
        return const FavouritesScreen();
      case NavbarItems.USER:
        return const UserScreen();
    }
  }
}

Widget bottomNavBar(NavigationBarState state, BuildContext context) {
  final navData = const [
    (icon: ImagesResource.PRODUCTS_ICON, label: StringsResource.PRODUCTS),
    (icon: ImagesResource.CATEGORIES_ICON, label: StringsResource.CATEGORIES),
    (icon: ImagesResource.FAVOURITES_ICON, label: StringsResource.FAVOURITES),
    (icon: ImagesResource.USER_ICON, label: StringsResource.USER),
  ];

  return SafeArea(
    child: ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(DimensionsResource.D_8),
        topRight: Radius.circular(DimensionsResource.D_8),
      ),
      child: Container(
        color: ColorsResource.COLOR_BLACK,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(navData.length, (index) {
            final isSelected = state.index == index;
            final bgColor =
                isSelected ? ColorsResource.LIGHT_BLACK : Colors.transparent;

            return GestureDetector(
              onTap: () {
                context.read<NavigationBarCubit>().getNavBarItems(
                  NavbarItems.values[index],
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: DimensionsResource.D_24.h,
                  horizontal: DimensionsResource.D_15.w,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    NavBarItem(
                      iconPath: navData[index].icon,
                      color: ColorsResource.WHITE,
                    ),
                    SizedBox(height: DimensionsResource.D_4.h),
                    Text(
                      navData[index].label,
                      style: GoogleFonts.poppins(
                        fontSize: DimensionsResource.D_12.sp,
                        fontWeight: FontWeight.w400,
                        color: ColorsResource.WHITE,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    ),
  );
}
