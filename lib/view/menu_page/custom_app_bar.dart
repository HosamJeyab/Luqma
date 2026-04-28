import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class CustomAppBar extends StatelessWidget {
  CustomAppBar({
    super.key,
    required this.tabController,
    required this.icon,
    required this.categories,
  });
  final TabController tabController;
  final IconData icon;
  final List<String> categories;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leading: Container(
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: AppColor.primaryColor.withAlpha(50),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Icon(icon, color: AppColor.primaryColor),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,

        children: [
          Text("menu_page.Menu".tr(), style: AppTextStyle.appbar),
          Text(
            DateFormat(
              'EEEE,  MMM d',
              context.locale.toString(),
            ).format(DateTime.now()),
            style: AppTextStyle.subAppbar,
          ),
        ],
      ),
      bottom: TabBar(
        controller: tabController,
        isScrollable: true,
        indicatorColor: AppColor.primaryColor,
        labelColor: AppColor.primaryColor,
        unselectedLabelColor: Colors.grey,
        tabs: categories.map((cat) => Tab(text: cat)).toList(),
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/cart');
              },
              icon: Icon(
                Icons.shopping_cart_checkout,
                color:
                    context.watch<CartProvider>().items.isEmpty
                        ? AppColor.formLabelTextColor
                        : AppColor.primaryColor,
              ),
            ),
            if (context.watch<CartProvider>().items.isNotEmpty)
              Positioned(
                right: 0,
                top: 0,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: AppColor.white,
                  child: Text(
                    context.watch<CartProvider>().items.length.toString(),
                    style: AppTextStyle.subTitle.copyWith(
                      color: AppColor.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
