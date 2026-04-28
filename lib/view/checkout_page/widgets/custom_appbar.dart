import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          margin: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColor.primaryColor.withAlpha(50),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(Icons.arrow_back, color: AppColor.primaryColor),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,

        children: [
          Text("checkout.Checkout".tr(), style: AppTextStyle.appbar),
          Text(
            DateFormat('EEEE,  MMM d', context.locale.toString())
                .format(DateTime.now()),
            style: AppTextStyle.subAppbar,
          ),
        ],
      ),
    );
  }
}
