import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;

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
          Text(title, style: AppTextStyle.appbar),
          Text(
            DateFormat('EEEE,  MMM d', context.locale.toString()).format(DateTime.now()),
            style: AppTextStyle.subAppbar,
          ),
        ],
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
