import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Cart/cartScreen.dart';
import 'package:nectar/feature/Home/Page/home_screen.dart';
import 'package:nectar/feature/Search/searchScreen.dart';
import 'package:nectar/feature/account/account_Screen.dart';
import 'package:nectar/feature/favorite/favoriteScreen.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  List<Widget>screens = [
    HomeScreen(),
    Searchscreen(),
    Cartscreen(),
    Favoritescreen(),
    AccountScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: Container (
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(
            color: App_Colors.grey.withValues(alpha: .2),
            spreadRadius: 5,
            blurRadius: 7,
            offset: Offset(0,3),
          )],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          )
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
            onTap: (index){
            setState(() {
              currentIndex=index;
            });
            },
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            backgroundColor: Colors.transparent,
            selectedItemColor: App_Colors.primarycolor,
            unselectedItemColor: App_Colors.grey,
            items: [
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(AppImages.shopSvg,
                colorFilter: ColorFilter.mode(App_Colors.primarycolor, BlendMode.srcIn),),
                icon: SvgPicture.asset(AppImages.shopSvg),
                label: 'Shop',
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(AppImages.ExpSvg,
                  colorFilter: ColorFilter.mode(App_Colors.primarycolor, BlendMode.srcIn),),
                icon: SvgPicture.asset(AppImages.ExpSvg),
                label: 'Explore',
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(AppImages.cartSvg,
                  colorFilter: ColorFilter.mode(App_Colors.primarycolor, BlendMode.srcIn),),
                icon: SvgPicture.asset(AppImages.cartSvg),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(AppImages.favSvg,
                  colorFilter: ColorFilter.mode(App_Colors.primarycolor, BlendMode.srcIn),),
                icon: SvgPicture.asset(AppImages.favSvg),
                label: 'Favorite',
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(AppImages.accSvg,
                  colorFilter: ColorFilter.mode(App_Colors.primarycolor, BlendMode.srcIn),),
                icon: SvgPicture.asset(AppImages.accSvg),
                label: 'Account',
              ),


            ]),
      ),
    );
  }
}