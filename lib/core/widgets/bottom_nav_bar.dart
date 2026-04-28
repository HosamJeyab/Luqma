import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/utils/handle_back.dart';
import 'package:luqma/provider/bottom_nav_bar_provider.dart';
import 'package:luqma/view/menu_page/menu_page.dart';
import 'package:luqma/view/orders_page/orders_page.dart';
import 'package:luqma/view/saved_page/saved_page.dart';
import 'package:luqma/view/setting_page/setting.dart';
import 'package:provider/provider.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, this.index});
  final int? index;

  @override
  Widget build(BuildContext context) {
    final bottomNavBarProvider = Provider.of<BottomNavBarProvider>(context);
    final List<Widget> _pages = [Menu(), Orders(), Saved(), const Setting()];

    return WillPopScope(
      onWillPop: () => HandleBack.handelBack(context),
      child: Scaffold(
        body: PageView(
          controller: bottomNavBarProvider.pageController,
          onPageChanged: (index) {
            bottomNavBarProvider.onPageChanged(index);
          },
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColor.white,
          selectedIconTheme: IconThemeData(color: AppColor.primaryColor),
          unselectedItemColor: AppColor.secondaryTextColor,
          selectedLabelStyle: TextStyle(color: AppColor.primaryColor),
          unselectedLabelStyle: TextStyle(color: AppColor.secondaryTextColor),
          type: BottomNavigationBarType.fixed,
          currentIndex: bottomNavBarProvider.selectedIndex,
          onTap: (index) {
            bottomNavBarProvider.changePage(index);
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_rounded),
              label: "widgets.Menu".tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_rounded),
              label: "widgets.Order".tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border_rounded),
              label: "widgets.Saved".tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: "widgets.Settings".tr(),
            ),
          ],
        ),
      ),
    );
  }
}
