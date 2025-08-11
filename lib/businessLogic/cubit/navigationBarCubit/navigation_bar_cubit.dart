import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../helper/enum/navbar_items.dart';
part 'navigation_bar_state.dart';

class NavigationBarCubit extends Cubit<NavigationBarState> {
  NavigationBarCubit() : super(const NavigationBarState(NavbarItems.PRODUCTS, 0));

  void getNavBarItems(NavbarItems navbarItem) {
    switch (navbarItem) {
      case NavbarItems.PRODUCTS:
        emit(const NavigationBarState(NavbarItems.PRODUCTS, 0));
        break;
      case NavbarItems.CATEGORIES:
        emit(const NavigationBarState(NavbarItems.CATEGORIES, 1));
        break;
      case NavbarItems.FAVOURITES:
        emit(const NavigationBarState(NavbarItems.FAVOURITES, 2));
        break;
      case NavbarItems.USER:
        emit(const NavigationBarState(NavbarItems.USER, 3));
        break;
    }
  }
}
