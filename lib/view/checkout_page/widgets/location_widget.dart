import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/core/const/app_text_style.dart';
import 'package:luqma/provider/location_provider.dart';
import 'package:luqma/view/checkout_page/widgets/pick_location.dart';
import 'package:provider/provider.dart';

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final locationProvider = Provider.of<LocationProvider>(context);
    return Column(
      children: [
        Text("checkout.Delivery_Address".tr(), style: AppTextStyle.appbar),
        Container(
          decoration: BoxDecoration(
            color: AppColor.primaryColor.withAlpha(50),
            borderRadius: BorderRadius.circular(18),
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PickLocation()),
              );
            },
            child: ListTile(
              //delivery address
              leading: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.home_outlined, color: AppColor.primaryColor),
              ),
              title: Text("checkout.Delivery_Address".tr(), style: AppTextStyle.appbar),
              subtitle: Text(
                locationProvider.address ?? "checkout.pick_your_location".tr(),
                style: AppTextStyle.subTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        //select location button
        Container(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PickLocation()),
              );
            },
            child: Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                locationProvider.address == null
                    ? "checkout.pick_your_location".tr()
                    : "checkout.Change_Location".tr(),
                style: AppTextStyle.appbar.copyWith(color: AppColor.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
