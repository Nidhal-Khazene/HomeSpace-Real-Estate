import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/chats/presentation/views/chats_view.dart';
import 'package:home_space/features/favourites/presentation/views/favourites_view.dart';
import 'package:home_space/features/settings/presentation/views/settings_view.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../features/home/presentation/views/home_view.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  static const routeName = "/bottomNav";

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int _selectedIndex = 0;
  final List<Widget> screens = const [
    HomeView(),
    FavouritesView(),
    ChatsView(),
    SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.kWhiteColor,
          boxShadow: [
            BoxShadow(
              color: AppColors.kShadowColor,
              spreadRadius: 2.r,
              blurRadius: 25.r,
              offset: Offset(0, -2.h),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.r),
            topRight: Radius.circular(32.r),
          ),
          child: NavigationBar(
            indicatorColor: AppColors.kTransparentColor,
            height: 72.h,
            backgroundColor: AppColors.kWhiteColor,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: [
              NavigationDestination(
                icon: Center(
                  child: Icon(
                    Iconsax.home_2_copy,
                    size: 20.r,
                    color: _selectedIndex == 0
                        ? AppColors.kMediumPrimaryColor
                        : AppColors.kFontPrimaryColor,
                  ),
                ),
                label: '',
              ),
              NavigationDestination(
                icon: Center(
                  child: SvgPicture.asset(
                    Assets.assetsImagesIconsHeartBlackOutlinedIcon,
                    width: 20.r,
                    height: 20.r,
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 1
                          ? AppColors.kMediumPrimaryColor
                          : AppColors.kFontPrimaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: "",
              ),
              NavigationDestination(
                icon: Center(
                  child: SvgPicture.asset(
                    Assets.assetsImagesIconsMessageminus,
                    width: 20.r,
                    height: 20.r,
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 2
                          ? AppColors.kMediumPrimaryColor
                          : AppColors.kFontPrimaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: '',
              ),
              NavigationDestination(
                icon: Center(
                  child: Icon(
                    Iconsax.setting_2_copy,
                    size: 20.r,
                    color: _selectedIndex == 3
                        ? AppColors.kMediumPrimaryColor
                        : AppColors.kFontPrimaryColor,
                  ),
                ),
                label: "",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
